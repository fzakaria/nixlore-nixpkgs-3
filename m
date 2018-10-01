From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: 2017-06-30 -> 0.11.0
Date: Mon, 01 Oct 2018 23:07:32 +0000
Message-ID: <47633.c426093299@nixpkgs.nixlore.dev>
In-Reply-To: <47633@nixpkgs.nixlore.dev>
References: <47633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47633#issuecomment-426093299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47633&attempt_id=6da84b84-d5a1-453b-ba7f-de66382c6d03)

Attempted: gen-oath-safe

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/52cyqrc0jm1advl2rryfp7881zn25ic2-gen-oath-safe-0.11.0/bin
patching script interpreter paths in /nix/store/52cyqrc0jm1advl2rryfp7881zn25ic2-gen-oath-safe-0.11.0
/nix/store/52cyqrc0jm1advl2rryfp7881zn25ic2-gen-oath-safe-0.11.0/bin/.gen-oath-safe-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/52cyqrc0jm1advl2rryfp7881zn25ic2-gen-oath-safe-0.11.0
```
