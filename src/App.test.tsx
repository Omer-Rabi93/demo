import React from 'react';
import { render, screen } from '@testing-library/react';
import App from './App';

test('renders hebrew header', () => {
  render(<App />);
  const headerElement = screen.getByText(/מנהל משימות - הדגמה/i);
  expect(headerElement).toBeInTheDocument();
});
