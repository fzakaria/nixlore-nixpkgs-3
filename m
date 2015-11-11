From: "ku1ik" <ku1ik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat fails to build on OS X
Date: Wed, 11 Nov 2015 09:40:33 +0000
Message-ID: <9156.c155716967@nixpkgs.nixlore.dev>
In-Reply-To: <9156@nixpkgs.nixlore.dev>
References: <9156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9156#issuecomment-155716967
X-GitHub-Login: ku1ik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It built successfully but... when I quit weechat I'm getting:

```
~ % weechat

*** Very bad! WeeChat is crashing (SIGSEGV received)
*** Full crash dump was saved to /Users/sickill/.weechat/weechat_crash_20151111_51815.log file.
***
*** Please help WeeChat developers to fix this bug:
***   1. If you have a core file, please run:  gdb /path/to/weechat core
***      then issue command: "bt full" and send result to developers
***      (see user's guide for more info about report of crashes).
***   2. Otherwise send backtrace (below), only if it is a complete trace.
***      Keep the crash log file, just in case developers ask you some info
***      (be careful, private info like passwords may be in this file).

======= WeeChat backtrace =======
(written by WeeChat 1.3, compiled on Jan 01 1970 00:00:01)
======= End of  backtrace =======
```
