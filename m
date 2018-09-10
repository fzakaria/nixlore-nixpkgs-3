From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 22:40:57 +0000
Message-ID: <46501.c420085109@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420085109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=415b8242-f8ee-4a8e-aa82-b1b25a9e81a2)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
Moving /nix/store/3x8l8w9j48dpb42xzp2c322m38wyy7f4-perl5.26.2-Plack-Test-ExternalServer-0.02/share/man/man3 to /nix/store/zjg52gj13y9p5n2vi0ypx260ykxxzb8d-perl5.26.2-Plack-Test-ExternalServer-0.02-devdoc/share/man/man3
Removing empty /nix/store/3x8l8w9j48dpb42xzp2c322m38wyy7f4-perl5.26.2-Plack-Test-ExternalServer-0.02/share/man/ and (possibly) its parents
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x8l8w9j48dpb42xzp2c322m38wyy7f4-perl5.26.2-Plack-Test-ExternalServer-0.02/lib
patching script interpreter paths in /nix/store/3x8l8w9j48dpb42xzp2c322m38wyy7f4-perl5.26.2-Plack-Test-ExternalServer-0.02
gzipping man pages under /nix/store/zjg52gj13y9p5n2vi0ypx260ykxxzb8d-perl5.26.2-Plack-Test-ExternalServer-0.02-devdoc/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/zjg52gj13y9p5n2vi0ypx260ykxxzb8d-perl5.26.2-Plack-Test-ExternalServer-0.02-devdoc
cannot build derivation '/nix/store/rksmwaypaw3x4jg380kl6r6163z1dwjc-perl5.26.2-Catalyst-Runtime-5.90118.drv': 4 dependencies couldn't be built
error: build of '/nix/store/3i9qdmrj58xw8ig1j90lsl20z97q7lqk-perl5.22.4-Test-Magpie-0.11.drv', '/nix/store/64n655cag857bwhfsiyfsw4wk56ypins-perl5.28.0-HTML-FormHandler-0.40068.drv', '/nix/store/brdq6vgk3r5ik8znw03w93wmv8v9h308-freecell-solver-4.18.0.drv', '/nix/store/fs215izbyqyirh9c362ypnbqhfjia4fg-perl5.24.4-Net-CoverArtArchive-1.02.drv', '/nix/store/rksmwaypaw3x4jg380kl6r6163z1dwjc-perl5.26.2-Catalyst-Runtime-5.90118.drv' failed
```
