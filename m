From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 17.3.6 -> 17.3.7, use llvm6
Date: Tue, 03 Apr 2018 13:30:35 +0000
Message-ID: <38385.c378250564@nixpkgs.nixlore.dev>
In-Reply-To: <38385@nixpkgs.nixlore.dev>
References: <38385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38385#issuecomment-378250564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38385&attempt_id=7729dc0e-a141-44e6-8202-d0bb930b21d9)

Attempted: libGL

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x6cmkbwk16zihkdmd1al7k7lmd9zpzjb-mesa-noglu-17.3.7-drivers
checking for references to /build in /nix/store/x6cmkbwk16zihkdmd1al7k7lmd9zpzjb-mesa-noglu-17.3.7-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/wg8mq41wf8qll373gsy8ks077ysgkm5p-mesa-noglu-17.3.7-osmesa
shrinking /nix/store/wg8mq41wf8qll373gsy8ks077ysgkm5p-mesa-noglu-17.3.7-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg8mq41wf8qll373gsy8ks077ysgkm5p-mesa-noglu-17.3.7-osmesa/lib
patching script interpreter paths in /nix/store/wg8mq41wf8qll373gsy8ks077ysgkm5p-mesa-noglu-17.3.7-osmesa
checking for references to /build in /nix/store/wg8mq41wf8qll373gsy8ks077ysgkm5p-mesa-noglu-17.3.7-osmesa...
building '/nix/store/wlqvmkv6lmlmag3przgwhi1kzm9fm6dd-libGL-1.0.0.drv'...
/nix/store/mm5k89zhxpq48gg0566w36d0a3zvz4lf-libGL-1.0.0
```
