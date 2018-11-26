From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.9 -> 1.0.10
Date: Mon, 26 Nov 2018 21:31:20 +0000
Message-ID: <51069.c441805705@nixpkgs.nixlore.dev>
In-Reply-To: <51069@nixpkgs.nixlore.dev>
References: <51069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51069#issuecomment-441805705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51069&attempt_id=45ec381d-f6a0-4e9d-800d-a568bfd2236a)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin
shrinking /nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin/bin/kustomize
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin/bin
patching script interpreter paths in /nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin
checking for references to /build in /nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/4i0ssfy522sgxf437b2nk35f7sy3q068-kustomize-1.0.10-bin
```
