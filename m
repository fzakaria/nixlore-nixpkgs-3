From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.2.1 -> 3.2.2
Date: Sat, 24 Nov 2018 00:46:46 +0000
Message-ID: <50972.c441333560@nixpkgs.nixlore.dev>
In-Reply-To: <50972@nixpkgs.nixlore.dev>
References: <50972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50972#issuecomment-441333560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50972&attempt_id=9c9ebafd-2195-4dcd-ac53-a52e939435d9)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2
shrinking /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2/bin/bison
gzipping man pages under /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2/share/man/
strip is /nix/store/8ka8xfsc330vavalzkpsl2war3hfavb4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2/lib  /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2/bin
patching script interpreter paths in /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2
/nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/3r0y46ddyam52pvl5f6hjw6i5n0vp705-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2...
/nix/store/xrm0dvjg9l6gpw9xcp2v8cxd0q0vxh70-bison-3.2.2
```
