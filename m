From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamsmtp: fix build after linuxHeaders update to 4.15
Date: Mon, 05 Mar 2018 09:50:44 +0000
Message-ID: <36329.c370365576@nixpkgs.nixlore.dev>
In-Reply-To: <36329@nixpkgs.nixlore.dev>
References: <36329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36329#issuecomment-370365576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36329&attempt_id=202f8960-08c2-48ff-9e3e-3449942e5ba3)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-clamsmtp-1.10.drv-0/clamsmtp-1.10'
make[1]: Leaving directory '/private/tmp/nix-build-clamsmtp-1.10.drv-0/clamsmtp-1.10'
post-installation fixup
gzipping man pages under /nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10/sbin
patching script interpreter paths in /nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10
moving /nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10/sbin/* to /nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10/bin
/nix/store/crdq36d5xr58l0yvcskn4r3vp4v7qzd5-clamsmtp-1.10
```
