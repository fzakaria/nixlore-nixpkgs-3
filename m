From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 5.2.3 -> 6.0.1
Date: Wed, 28 Feb 2018 03:29:22 +0000
Message-ID: <35969.c369109718@nixpkgs.nixlore.dev>
In-Reply-To: <35969@nixpkgs.nixlore.dev>
References: <35969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35969#issuecomment-369109718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35969&attempt_id=f52536c4-fc65-46af-9ca0-c5c656ad319a)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1/lib  /nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1/bin 
patching script interpreter paths in /nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1
/nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-pmd-6.0.1.drv-0 in /nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1...
/nix/store/bi514yar6zzf7i7c78ndlha1pba51ld2-pmd-6.0.1
```
