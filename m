From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: 4.0 -> 4.1
Date: Sun, 28 Oct 2018 11:07:11 +0000
Message-ID: <49332.c433695292@nixpkgs.nixlore.dev>
In-Reply-To: <49332@nixpkgs.nixlore.dev>
References: <49332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49332#issuecomment-433695292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49332&attempt_id=fe156a1b-0a99-4bfa-b34e-6bdc7f331286)

Attempted: mdadm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1
shrinking /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/sbin/mdmon
shrinking /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/sbin/mdadm
gzipping man pages under /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/lib  /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/sbin
patching script interpreter paths in /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1
checking for references to /build in /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1...
moving /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/sbin/* to /nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1/bin
/nix/store/45shkk7yicb4cskxk3lvmk045b6i21qr-mdadm-4.1
```
