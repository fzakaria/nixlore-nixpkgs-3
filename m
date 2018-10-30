From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.0 -> 3.2.1, enable tests, now uses libidn2
Date: Tue, 30 Oct 2018 15:27:50 +0000
Message-ID: <49390.c434347163@nixpkgs.nixlore.dev>
In-Reply-To: <49390@nixpkgs.nixlore.dev>
References: <49390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49390#issuecomment-434347163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49390&attempt_id=f7d5e1d5-d2a4-4351-b6c3-2565cbd22953)

Attempted: notmuch, astroid

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14
shrinking /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14/bin/..astroid-wrapped-wrapped
shrinking /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14/lib/astroid/web-extensions/libtvextension.so
gzipping man pages under /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14/lib  /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14/bin
patching script interpreter paths in /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14
checking for references to /build in /nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14...
/nix/store/5ns6hkkkm5gkqb470g701562sj8r7w5j-notmuch-0.28
/nix/store/bl64ddh8g99mbmw6cs07b0bs7hwxr8ak-astroid-0.14
```
