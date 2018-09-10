From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 23:13:34 +0000
Message-ID: <46501.c420091570@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420091570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=981b19c8-702f-4cd0-810a-0340343fd105)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
Moving /nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118/share/man/man3 to /nix/store/ljvx2yzsh95bzdkhsc30rcf22rcalcr1-perl5.26.2-Catalyst-Runtime-5.90118-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118/share/man': Directory not empty
gzipping man pages under /nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118/lib  /nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118/bin
patching script interpreter paths in /nix/store/q3gkp633ns6qjcrfq95k7fdslxp6v8x5-perl5.26.2-Catalyst-Runtime-5.90118
gzipping man pages under /nix/store/ljvx2yzsh95bzdkhsc30rcf22rcalcr1-perl5.26.2-Catalyst-Runtime-5.90118-devdoc/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ljvx2yzsh95bzdkhsc30rcf22rcalcr1-perl5.26.2-Catalyst-Runtime-5.90118-devdoc
error: build of '/nix/store/7fr3asvzwy49gvlkklgg008g9in3vjd9-freecell-solver-4.18.0.drv' failed
```
