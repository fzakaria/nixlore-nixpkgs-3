From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.bcc build fails
Date: Sat, 02 Mar 2019 18:56:37 +0000
Message-ID: <56724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56724
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://hydra.nixos.org/build/89686856/nixlog/1
```
In file included from /build/source/src/cc/frontends/b/parser.h:21:0,
                 from /build/source/src/cc/frontends/b/loader.cc:17:
/build/source/src/cc/frontends/b/lexer.h:22:10: fatal error: FlexLexer.h: No such file or directory
 #include <FlexLexer.h>
          ^~~~~~~~~~~~~
compilation terminated.
```
### Steps to reproduce

Try to install `linuxPackages.bcc` or `linuxPackages_hardened.bcc` on nixpkgs master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56724
