From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: 0.32.2 -> 0.32.3
Date: Sat, 31 Mar 2018 15:36:22 +0000
Message-ID: <38234.c377701567@nixpkgs.nixlore.dev>
In-Reply-To: <38234@nixpkgs.nixlore.dev>
References: <38234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38234#issuecomment-377701567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38234&attempt_id=f57122be-d629-4670-b119-8e32854a83ec)

Attempted: icoutils

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-icoutils-0.32.3.drv-0/icoutils-0.32.3'
make[1]: Leaving directory '/private/tmp/nix-build-icoutils-0.32.3.drv-0/icoutils-0.32.3'
post-installation fixup
gzipping man pages under /nix/store/v3vd4jgb4jnkl45d69r7qkc82wmkd7h9-icoutils-0.32.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3vd4jgb4jnkl45d69r7qkc82wmkd7h9-icoutils-0.32.3/bin
patching script interpreter paths in /nix/store/v3vd4jgb4jnkl45d69r7qkc82wmkd7h9-icoutils-0.32.3
/nix/store/v3vd4jgb4jnkl45d69r7qkc82wmkd7h9-icoutils-0.32.3/bin/.extresso-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl -w"
/nix/store/v3vd4jgb4jnkl45d69r7qkc82wmkd7h9-icoutils-0.32.3/bin/.genresscript-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/bin/perl -w"
```
