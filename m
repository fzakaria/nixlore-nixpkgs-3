From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Tue, 11 Sep 2018 00:12:15 +0000
Message-ID: <46501.c420102482@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420102482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=050fa85a-ea17-40b6-ae8c-8e6d28cec6d4)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ynfdglmnviirmn6d6371d7xdpsc9fnap-perl5.26.2-Catalyst-Runtime-5.90118-devdoc
gzipping man pages under /nix/store/ynfdglmnviirmn6d6371d7xdpsc9fnap-perl5.26.2-Catalyst-Runtime-5.90118-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ynfdglmnviirmn6d6371d7xdpsc9fnap-perl5.26.2-Catalyst-Runtime-5.90118-devdoc
checking for references to /build in /nix/store/ynfdglmnviirmn6d6371d7xdpsc9fnap-perl5.26.2-Catalyst-Runtime-5.90118-devdoc...
/nix/store/qw6h4i7gidizi7sg58jdhvgpmyhrsa2j-freecell-solver-4.18.0
/nix/store/2jy13sn2gxcp5xyzm8da2nc5avk4b882-perl5.28.0-HTML-FormHandler-0.40068
/nix/store/1r2i6n8nql5nfhr1a0pd5smqzf86if7y-perl5.22.4-Test-Magpie-0.11
/nix/store/2c7dlmnjv9wva2rwndpwl672p9kzdnf9-perl5.26.2-Catalyst-Runtime-5.90118
/nix/store/xkzjyhpnzjp04xi9sd463h5zdw38m7bv-perl5.24.4-Net-CoverArtArchive-1.02
```
