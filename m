From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Thu, 08 Nov 2018 18:35:34 +0000
Message-ID: <49928.c437108347@nixpkgs.nixlore.dev>
In-Reply-To: <49928@nixpkgs.nixlore.dev>
References: <49928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49928#issuecomment-437108347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49928&attempt_id=26fce3b8-61f7-45f5-bff1-14a3d6e0cc11)

Attempted: syncplay

Partial log (click to expand)
```
chmod 755 /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0/share/applications/syncplay-server.desktop
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0/lib  /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0/bin
patching script interpreter paths in /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0
checking for references to /build in /nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0...
wrapping `/nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0/bin/syncplay-server'...
wrapping `/nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0/bin/syncplay'...
/nix/store/2bw9qplg7flxs9gk1j49k87g988iz3jr-syncplay-1.6.0
```
