From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Wed, 28 Feb 2018 02:13:18 +0000
Message-ID: <35916.c369096998@nixpkgs.nixlore.dev>
In-Reply-To: <35916@nixpkgs.nixlore.dev>
References: <35916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35916#issuecomment-369096998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35916&attempt_id=24547f78-ea4a-4dcd-8693-d3e77eb94d20)

Partial log (click to expand)
```
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c ndisasm /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/bin/ndisasm
mkdir -p /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/share/man/man1
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ./nasm.1 /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/share/man/man1/nasm.1
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ./ndisasm.1 /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/share/man/man1/ndisasm.1
post-installation fixup
gzipping man pages under /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03/bin
patching script interpreter paths in /nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03
/nix/store/2f32f294dxjf8pv291h4mi807p52j4s9-nasm-2.13.03
```
