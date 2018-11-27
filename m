From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Tue, 27 Nov 2018 15:55:47 +0000
Message-ID: <50923.c442110883@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-442110883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50923&attempt_id=0c2efdd2-0e94-4e4e-9ce2-f883f9146006)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1
shrinking /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1/bin/cargo-generate-nixfile
shrinking /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1/bin/carnix
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1/lib  /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1/bin
patching script interpreter paths in /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1
checking for references to /build in /nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1...
/nix/store/s6f8zm5r8vr01024sgmkxpgpjg4bcn37-rust_carnix-0.9.1
/nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13
```
