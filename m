From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.3.0 -> 10.4.1
Date: Thu, 14 Jun 2018 08:52:25 +0000
Message-ID: <41980.c397221506@nixpkgs.nixlore.dev>
In-Reply-To: <41980@nixpkgs.nixlore.dev>
References: <41980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41980#issuecomment-397221506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41980&attempt_id=6dbba412-916f-4adb-b613-ae9ebf67d241)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1
shrinking /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1/bin/node
gzipping man pages under /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1/bin
patching script interpreter paths in /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1
checking for references to /build in /nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1...
/nix/store/92hpxqhrs73yjvwqqwmgmrvpdcmik885-nodejs-slim-10.4.1
```
