From: "fsteinel" <fsteinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thttpd: update from 2.26 to 2.27
Date: Wed, 09 Mar 2016 01:30:24 +0000
Message-ID: <13776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13776
X-GitHub-Login: fsteinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

`Linux nixos 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux`
`15.09.1119.f6d1666 (Dingo)`
`nix-env (Nix) 1.10`
"15.09.1119.f6d1666"
## Issue

from http://www.acme.com/software/thttpd/#releasenotes
New in version 2.27:

```
Stats syslogs changed from LOG_INFO to LOG_NOTICE.
Use memmove() for self-overlapping string copies instead of strcpy().
Couple of subroutine name changes for consistency.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13776
