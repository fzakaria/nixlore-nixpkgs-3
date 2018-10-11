From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nload` output corrupting a few seconds after starting
Date: Thu, 11 Oct 2018 12:33:03 +0000
Message-ID: <48017.c428937604@nixpkgs.nixlore.dev>
In-Reply-To: <48017@nixpkgs.nixlore.dev>
References: <48017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48017#issuecomment-428937604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48017&attempt_id=f0cf9c46-53f6-4399-8d55-2aba74142c01)

Attempted: nload

Partial log (click to expand)
```
make[1]: Leaving directory '/build/nload-0.7.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4
shrinking /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4/bin/nload
gzipping man pages under /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4/bin
patching script interpreter paths in /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4
checking for references to /build in /nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4...
/nix/store/y6nppkpy1irwax7708i7wbkgv79f0lf9-nload-0.7.4
```
