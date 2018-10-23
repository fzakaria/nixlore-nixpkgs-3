From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.5.1 -> 1.6.0
Date: Tue, 23 Oct 2018 17:25:16 +0000
Message-ID: <48900.c432341383@nixpkgs.nixlore.dev>
In-Reply-To: <48900@nixpkgs.nixlore.dev>
References: <48900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48900#issuecomment-432341383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48900&attempt_id=d6f2be72-a594-4eba-a198-8cfc62e0218a)

Attempted: twa

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0/bin
patching script interpreter paths in /nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0
/nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/f6s445jvnwfnpba2faxj16r8ak4pif6b-gawk-4.2.1/bin/awk -f"
/nix/store/56v45ikcrcp0bh8c0fica0r92c1xzrih-twa-1.6.0
```
