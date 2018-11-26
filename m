From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: write cargo config to temporary file instead of source dir
Date: Mon, 26 Nov 2018 14:58:17 +0000
Message-ID: <51028.c441667982@nixpkgs.nixlore.dev>
In-Reply-To: <51028@nixpkgs.nixlore.dev>
References: <51028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51028#issuecomment-441667982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51028&attempt_id=e60a00d2-a891-4708-a8e4-447eaa1843d8)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0/man to /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0
shrinking /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0/bin/fd
gzipping man pages under /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0/bin
patching script interpreter paths in /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0
checking for references to /build in /nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0...
/nix/store/z3wzjfn1qrmw5g37zia16ss4i1173x95-fd-7.2.0
```
