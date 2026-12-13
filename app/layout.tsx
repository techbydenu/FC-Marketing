import type { Metadata } from "next"; import "./globals.css";
export const metadata:Metadata={title:"FC Marketing | Creative Marketing. Powerful Results.",description:"FC Marketing — creative marketing, content and brand growth."};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="en"><body>{children}</body></html>}
