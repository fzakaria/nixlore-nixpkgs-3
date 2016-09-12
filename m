From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Mon, 12 Sep 2016 21:59:50 +0000
Message-ID: <18535.c246508541@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-246508541
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me on latest master (6a9fb8b9e0ab806ae83a19a001f742f78087dd5d):

```
rasen@Larry ~/nixpkgs> ./result/bin/calibre-debug -g
calibre 2.66  embedded-python: False is64bit: True
Linux-4.4.18-x86_64-with-glibc2.2.5 Linux ('64bit', 'ELF')
('Linux', '4.4.18', '#1-NixOS SMP Tue Aug 16 07:31:54 UTC 2016')
Python 2.7.12
Linux: ('', '', '')
devicePixelRatio: 1.0
logicalDpi: 96.0756501182 x 96.0504201681
physicalDpi: 106.387434555 x 106.822429907
Starting up...
Failed to create system tray icon, your desktop environment probably does not support the StatusNotifier spec
Started up in 1.63 seconds with 96 books
```
