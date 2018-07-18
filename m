From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: more include fixes
Date: Wed, 18 Jul 2018 23:16:58 +0000
Message-ID: <43760.c406103222@nixpkgs.nixlore.dev>
In-Reply-To: <43760@nixpkgs.nixlore.dev>
References: <43760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43760#issuecomment-406103222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43760&attempt_id=4a7d683b-8f43-4963-a438-0d61750d818b)

Attempted: mesa_drivers

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l038l6s0c7k94mqbyzyhjh5mg32kxsid-mesa-noglu-18.1.4-drivers/lib
patching script interpreter paths in /nix/store/l038l6s0c7k94mqbyzyhjh5mg32kxsid-mesa-noglu-18.1.4-drivers
checking for references to /build in /nix/store/l038l6s0c7k94mqbyzyhjh5mg32kxsid-mesa-noglu-18.1.4-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/dcg6qa8x5dk8hqnajpf0d4idyamiwk1p-mesa-noglu-18.1.4-osmesa
shrinking /nix/store/dcg6qa8x5dk8hqnajpf0d4idyamiwk1p-mesa-noglu-18.1.4-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcg6qa8x5dk8hqnajpf0d4idyamiwk1p-mesa-noglu-18.1.4-osmesa/lib
patching script interpreter paths in /nix/store/dcg6qa8x5dk8hqnajpf0d4idyamiwk1p-mesa-noglu-18.1.4-osmesa
checking for references to /build in /nix/store/dcg6qa8x5dk8hqnajpf0d4idyamiwk1p-mesa-noglu-18.1.4-osmesa...
/nix/store/l038l6s0c7k94mqbyzyhjh5mg32kxsid-mesa-noglu-18.1.4-drivers
```
