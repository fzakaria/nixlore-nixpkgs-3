From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:35:48 +0000
Message-ID: <45517.c415592743@nixpkgs.nixlore.dev>
In-Reply-To: <45517@nixpkgs.nixlore.dev>
References: <45517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45517#issuecomment-415592743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45517&attempt_id=d48b34a3-914c-4f17-91f8-b930a9b286a3)

Attempted: synthv1

Partial log (click to expand)
```
shrinking /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2/lib/libsynthv1.so.0.9.2
shrinking /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2/bin/synthv1_jack
gzipping man pages under /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2/lib  /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2/bin
patching script interpreter paths in /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2
checking for references to /build in /nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/qj4qwjas64vh89hsrkxfg52wsf2j6alj-synthv1-0.9.2
```
