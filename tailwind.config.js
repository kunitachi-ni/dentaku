/** @type {import('tailwindcss').Config} */
module.exports = {
  // HTMLに埋め込まれているJavaScript内のclassNameも含めて走査します。
  content: ['./index.html'],
  darkMode: 'class',
  theme: {
    extend: {
      fontFamily: {
        sans: ['Inter', 'Noto Sans JP', 'sans-serif'],
        mono: ['JetBrains Mono', 'monospace'],
      },
    },
  },
  plugins: [],
};
