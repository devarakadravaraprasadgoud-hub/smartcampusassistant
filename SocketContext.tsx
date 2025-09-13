import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react';
import { io, Socket } from 'socket.io-client';
import { useAuth } from './AuthContext';

interface SocketContextType {
  socket: Socket | null;
  isConnected: boolean;
  sendMessage: (message: string, context?: any) => void;
  onMessageReceived: (callback: (data: any) => void) => void;
  offMessageReceived: (callback: (data: any) => void) => void;
  onError: (callback: (data: any) => void) => void;
  offError: (callback: (data: any) => void) => void;
}

const SocketContext = createContext<SocketContextType | undefined>(undefined);

export const SocketProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [socket, setSocket] = useState<Socket | null>(null);
  const [isConnected, setIsConnected] = useState(false);
  const { user } = useAuth();

  useEffect(() => {
    if (user) {
      const socketUrl = process.env.REACT_APP_SOCKET_URL || 'http://localhost:5000';
      const newSocket = io(socketUrl, {
        transports: ['websocket', 'polling'],
        timeout: 20000,
      });

      newSocket.on('connect', () => {
        console.log('Connected to server');
        setIsConnected(true);
        
        // Join user's chat room
        newSocket.emit('join_chat', user.id);
      });

      newSocket.on('disconnect', () => {
        console.log('Disconnected from server');
        setIsConnected(false);
      });

      newSocket.on('connect_error', (error) => {
        console.error('Connection error:', error);
        setIsConnected(false);
      });

      setSocket(newSocket);

      return () => {
        newSocket.close();
      };
    } else {
      if (socket) {
        socket.close();
        setSocket(null);
        setIsConnected(false);
      }
    }
  }, [user]);

  const sendMessage = (message: string, context?: any) => {
    if (socket && isConnected) {
      socket.emit('send_message', {
        message,
        userId: user?.id,
        context
      });
    }
  };

  const onMessageReceived = (callback: (data: any) => void) => {
    if (socket) {
      socket.on('message_received', callback);
    }
  };

  const offMessageReceived = (callback: (data: any) => void) => {
    if (socket) {
      socket.off('message_received', callback);
    }
  };

  const onError = (callback: (data: any) => void) => {
    if (socket) {
      socket.on('error', callback);
    }
  };

  const offError = (callback: (data: any) => void) => {
    if (socket) {
      socket.off('error', callback);
    }
  };

  const value = {
    socket,
    isConnected,
    sendMessage,
    onMessageReceived,
    offMessageReceived,
    onError,
    offError
  };

  return (
    <SocketContext.Provider value={value}>
      {children}
    </SocketContext.Provider>
  );
};

export const useSocket = () => {
  const context = useContext(SocketContext);
  if (context === undefined) {
    throw new Error('useSocket must be used within a SocketProvider');
  }
  return context;
};
