From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: 0.5.12 -> 0.5.13
Date: Wed, 28 Feb 2018 02:15:26 +0000
Message-ID: <35911.c369097375@nixpkgs.nixlore.dev>
In-Reply-To: <35911@nixpkgs.nixlore.dev>
References: <35911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35911#issuecomment-369097375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35911&attempt_id=744f69a5-9d45-45e3-9dbd-a9c6fcc88383)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-munge-0.5.13.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-munge-0.5.13.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/lib  /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/bin  /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/sbin
patching script interpreter paths in /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13
moving /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/sbin/* to /nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13/bin
/nix/store/2v2a18id29af8sxpshwbrnxhhnmc5x9k-munge-0.5.13
```
