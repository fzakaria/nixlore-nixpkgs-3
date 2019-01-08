From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb does not work on macOS Mojave
Date: Tue, 08 Jan 2019 11:03:52 +0000
Message-ID: <51293.c452260028@nixpkgs.nixlore.dev>
In-Reply-To: <51293@nixpkgs.nixlore.dev>
References: <51293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51293#issuecomment-452260028
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be fixed once #52730 hits master.

I still get the error with `gdb 8.2.1` from `staging`:
```
% gdb /usr/bin/true 
GNU gdb (GDB) 8.2.1
Copyright (C) 2018 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-apple-darwin".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
BFD: /usr/bin/true: unknown load command 0x32
BFD: /usr/bin/true: unknown load command 0x32
BFD: /usr/bin/true: unknown load command 0x32
"/usr/bin/true": not in executable format: file format not recognized
```
