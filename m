From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.1.0 -> 1.1.1
Date: Thu, 15 Feb 2018 20:31:57 +0000
Message-ID: <35018.c366052485@nixpkgs.nixlore.dev>
In-Reply-To: <35018@nixpkgs.nixlore.dev>
References: <35018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35018#issuecomment-366052485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35018&attempt_id=ad16cc91-e99f-4cf4-b761-19456812cfb7)

Partial log (click to expand)
```
shrinking /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/lib/perl5/aarch64-linux-thread-multi/auto/Irssi/UI/UI.so
shrinking /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/lib/perl5/aarch64-linux-thread-multi/auto/Irssi/Irc/Irc.so
shrinking /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/lib/perl5/aarch64-linux-thread-multi/auto/Irssi/Irssi.so
shrinking /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/lib/irssi/modules/libirc_proxy.so
gzipping man pages under /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/lib  /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1/bin
patching script interpreter paths in /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1
checking for references to /build in /nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1...
/nix/store/x593wmpr9rgid4d8qci298rwnkk2573x-irssi-1.1.1
```
