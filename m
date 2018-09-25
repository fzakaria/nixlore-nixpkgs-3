From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brightnessctl: 0.3.2 -> 0.4
Date: Tue, 25 Sep 2018 15:26:14 +0000
Message-ID: <47336.c424389431@nixpkgs.nixlore.dev>
In-Reply-To: <47336@nixpkgs.nixlore.dev>
References: <47336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47336#issuecomment-424389431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47336&attempt_id=eab22b7a-bc3b-4b63-ab18-9e2d692f1a8d)

Attempted: brightnessctl

Partial log (click to expand)
```
make: 'install_udev_rules' is up to date.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4
shrinking /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4/bin/brightnessctl
gzipping man pages under /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4/lib  /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4/bin
patching script interpreter paths in /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4
checking for references to /build in /nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4...
/nix/store/m3yyn6l5dzg18fd52w8bh5vrrs0i1nfs-brightnessctl-0.4
```
