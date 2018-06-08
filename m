From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Fri, 08 Jun 2018 19:46:46 +0000
Message-ID: <41375.c395869469@nixpkgs.nixlore.dev>
In-Reply-To: <41375@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#issuecomment-395869469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41375&attempt_id=42a15d69-9322-4b4b-a81c-4c7cad51349c)

Attempted: mosh

The following builds were skipped because they don't evaluate on x86_64-darwin: libutempter

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
make[2]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
post-installation fixup
gzipping man pages under /nix/store/j0ax2l8v7dpkznakgwi7ml76md6xj6bz-mosh-1.3.2/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0ax2l8v7dpkznakgwi7ml76md6xj6bz-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/j0ax2l8v7dpkznakgwi7ml76md6xj6bz-mosh-1.3.2
/nix/store/j0ax2l8v7dpkznakgwi7ml76md6xj6bz-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zhg6b797gc7iqaimph1lvw971npmcx8m-perl-5.24.3/bin/perl"
/nix/store/j0ax2l8v7dpkznakgwi7ml76md6xj6bz-mosh-1.3.2
```
