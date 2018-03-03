From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sat, 03 Mar 2018 15:17:05 +0000
Message-ID: <35439.c370154802@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370154802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35439&attempt_id=3e8e47a5-c052-4147-a899-c974d979aa71)

Partial log (click to expand)
```
building '/nix/store/ns3bsw9nc0ni02k37li6d9wn3fpxqxwa-ocaml-bap-1.4.0.drv'...
unpacking sources
unpacking source archive /nix/store/gch8cxi2xhh3dvjdd7nnza7708p9rd1q-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/63zbi3rydzzfn1nasy72v99qc6pv42i3-ocaml-bap-1.4.0 --enable-everything --disable-ida --disable-fsi-benchmark --with-llvm-config=/nix/store/9f58zhm11iq8ja3y5d2lwhzkgcrfvm7z-llvm-3.8.1/bin/llvm-config
builder for '/nix/store/ns3bsw9nc0ni02k37li6d9wn3fpxqxwa-ocaml-bap-1.4.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/ns3bsw9nc0ni02k37li6d9wn3fpxqxwa-ocaml-bap-1.4.0.drv' failed
```
