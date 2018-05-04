From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup-generator: add postFixup
Date: Fri, 04 May 2018 22:50:25 +0000
Message-ID: <38961.c386754284@nixpkgs.nixlore.dev>
In-Reply-To: <38961@nixpkgs.nixlore.dev>
References: <38961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38961#issuecomment-386754284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38961&attempt_id=1981e7db-08bb-4e15-9984-a7446a0469c8)

Attempted: systemd-cryptsetup-generator

Partial log (click to expand)
```
shrinking /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib/systemd/system-generators/systemd-cryptsetup-generator
shrinking /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib/systemd/libsystemd-shared-238.so
shrinking /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib/systemd/systemd-cryptsetup
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib
patching script interpreter paths in /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator
checking for references to /build in /nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator...
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib/systemd/systemd-cryptsetup’
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator/lib/systemd/system-generators/systemd-cryptsetup-generator’
/nix/store/vdjbjgjcirlxgnj8sihrr7472nwawyvj-systemd-cryptsetup-generator
```
