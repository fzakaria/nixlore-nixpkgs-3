From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 23:46:47 +0000
Message-ID: <46501.c420097841@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420097841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=6d0bd2e8-0c4a-47f8-923f-6c756a832f6b)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9610lzggfiipp8ga9nyl5cx41fjlyx9s-perl5.26.2-Catalyst-Runtime-5.90118-devdoc
gzipping man pages under /nix/store/9610lzggfiipp8ga9nyl5cx41fjlyx9s-perl5.26.2-Catalyst-Runtime-5.90118-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9610lzggfiipp8ga9nyl5cx41fjlyx9s-perl5.26.2-Catalyst-Runtime-5.90118-devdoc
checking for references to /build in /nix/store/9610lzggfiipp8ga9nyl5cx41fjlyx9s-perl5.26.2-Catalyst-Runtime-5.90118-devdoc...
/nix/store/m4m82gvihpdm5xz1rlidqi58ihin595j-freecell-solver-4.18.0
/nix/store/5fqa3dhszkfgbpdjp9s4bh5y9yk8nl7c-perl5.28.0-HTML-FormHandler-0.40068
/nix/store/04x7nxfhhbm8a5cgw7z655s1rj2fmhzr-perl5.22.4-Test-Magpie-0.11
/nix/store/lm01c8ysw2r7xpcpzm1p2nk0c4xzj43y-perl5.26.2-Catalyst-Runtime-5.90118
/nix/store/89s9zsxvvpj0kvw2cga39ddcgj0by3ip-perl5.24.4-Net-CoverArtArchive-1.02
```
