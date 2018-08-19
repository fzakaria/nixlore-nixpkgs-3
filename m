From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.2.2
Date: Sun, 19 Aug 2018 22:25:04 +0000
Message-ID: <44192.c414160289@nixpkgs.nixlore.dev>
In-Reply-To: <44192@nixpkgs.nixlore.dev>
References: <44192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44192#issuecomment-414160289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44192&attempt_id=fa6688f9-cc26-47d0-8b45-7e81650250e3)

Attempted: consul

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin
shrinking /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin/bin/certgen
shrinking /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin/bin/consul
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin/bin
patching script interpreter paths in /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin
checking for references to /build in /nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin...
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
/nix/store/dwwikf9ww7zycwmlfw3d8a1nrjdrnldd-consul-1.2.2-bin
```
