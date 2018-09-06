From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.6 -> 18.7
Date: Thu, 06 Sep 2018 18:50:41 +0000
Message-ID: <46184.c419202688@nixpkgs.nixlore.dev>
In-Reply-To: <46184@nixpkgs.nixlore.dev>
References: <46184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46184#issuecomment-419202688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46184&attempt_id=03493846-6e01-43a5-9d6a-e24aacbbffdf)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7
shrinking /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7/bin/snd
gzipping man pages under /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7/bin
patching script interpreter paths in /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7
checking for references to /build in /nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7...
/nix/store/k2f47a5xjmwbbnszjlma69b14i1mw64x-snd-18.7
```
