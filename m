From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.0 -> 1.12.1
Date: Sun, 04 Nov 2018 10:37:24 +0000
Message-ID: <48103.c435658631@nixpkgs.nixlore.dev>
In-Reply-To: <48103@nixpkgs.nixlore.dev>
References: <48103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48103#issuecomment-435658631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48103&attempt_id=403930a2-8cdd-4141-a678-7bf9045101d1)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
checking for references to /build in /nix/store/4a8q04aza95mqjlplqrnw0z1khcfnrm3-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l73hzp6m5wq04g9pxwacw1ryprlxmhsy-gpgme-1.11.1-info
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l73hzp6m5wq04g9pxwacw1ryprlxmhsy-gpgme-1.11.1-info
checking for references to /build in /nix/store/l73hzp6m5wq04g9pxwacw1ryprlxmhsy-gpgme-1.11.1-info...
building '/nix/store/2dhdrw2n48wisxlzjsd1zvvj3820i249-grub-config.xml.drv'...
warning: unable to download 'https://cache.nixos.community/fpxmricsp9inn8qww2q4wlk3vm6s44y1.narinfo': Error in the HTTP2 framing layer (16); retrying in 316 ms
warning: unable to download 'https://hydra.mayflower.de/fpxmricsp9inn8qww2q4wlk3vm6s44y1.narinfo': Error in the HTTP2 framing layer (16); retrying in 262 ms
error (ignored): writing to file: No space left on device
error: writing to file: No space left on device
```
