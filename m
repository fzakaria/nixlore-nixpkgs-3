From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-cryptsetup-generator: cryptsetup belongs to buildInputs
Date: Wed, 29 Aug 2018 16:10:50 +0000
Message-ID: <45754.c417010510@nixpkgs.nixlore.dev>
In-Reply-To: <45754@nixpkgs.nixlore.dev>
References: <45754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45754#issuecomment-417010510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45754&attempt_id=88434eb3-4af5-4b19-aa68-70ac42b76894)

Attempted: systemd-cryptsetup-generator

Partial log (click to expand)
```
shrinking /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib/systemd/system-generators/systemd-cryptsetup-generator
shrinking /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib/systemd/libsystemd-shared-239.so
shrinking /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib/systemd/systemd-cryptsetup
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib
patching script interpreter paths in /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239
checking for references to /build in /nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239...
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib/systemd/systemd-cryptsetup’
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239/lib/systemd/system-generators/systemd-cryptsetup-generator’
/nix/store/08kmn8kpwyq33npi1fz9n7j0saz7nnyv-systemd-cryptsetup-generator-239
```
