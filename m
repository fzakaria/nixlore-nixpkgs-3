From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua 5.1 and 5.2 are missing popen support
Date: Wed, 25 Sep 2013 09:39:37 +0000
Message-ID: <1009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1009
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in lua-5.0.3:
% lua
Lua 5.0.3  Copyright (C) 1994-2006 Tecgraf, PUC-Rio

> io.popen("acpi")

in lua-5.1.5:
% lua  
Lua 5.1.5  Copyright (C) 1994-2012 Lua.org, PUC-Rio

> io.popen("ls")
> stdin:1: 'popen' not supported
> stack traceback:
>     [C]: in function 'popen'
>     stdin:1: in main chunk
>     [C]: ?

similarly for lua-5.2.

like this awesome's extra obvious library breaks.

@peti: any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1009
