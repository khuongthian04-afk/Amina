'use client';
import {useEffect,useState} from 'react';
export default function ThemeToggle(){
 const [dark,setDark]=useState(false);
 useEffect(()=>{const saved=localStorage.getItem('amina-theme');const prefers=window.matchMedia('(prefers-color-scheme: dark)').matches;const value=saved?saved==='dark':prefers;setDark(value);document.documentElement.dataset.theme=value?'dark':'light'},[]);
 function toggle(){const value=!dark;setDark(value);document.documentElement.dataset.theme=value?'dark':'light';localStorage.setItem('amina-theme',value?'dark':'light')}
 return <button className="theme-toggle" onClick={toggle} aria-label={dark?'Chuyển sang chế độ sáng':'Chuyển sang chế độ tối'} title={dark?'Chế độ sáng':'Chế độ tối'}>{dark?'☼':'☾'}</button>
}
