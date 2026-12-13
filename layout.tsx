import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title:'Amina. — Thư viện truyện dịch', description:'Một thế giới, nhiều câu chuyện. Thư viện truyện dịch AMINA.' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="vi"><body>{children}</body></html>; }
