From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Wed, 25 Apr 2018 02:19:44 +0000
Message-ID: <39457.c384140282@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384140282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39457&attempt_id=93e72db3-b3ad-4f1d-838c-b62d13fd670d)

Attempted: bash, stdenv, texinfo

Partial log (click to expand)
```
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/7zcrxs3pcwi4495n0z1ka114s5b9xmpz-findutils-4.6.0/libexec  /nix/store/7zcrxs3pcwi4495n0z1ka114s5b9xmpz-findutils-4.6.0/bin
checking for references to /build in /nix/store/7zcrxs3pcwi4495n0z1ka114s5b9xmpz-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/v9p9r8fh9dbpafb8k1yvn70ll3j92cf7-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/v9p9r8fh9dbpafb8k1yvn70ll3j92cf7-findutils-4.6.0-info...
building '/nix/store/rg8jxfhh61nbabgmn68drcfqg8jf0aa0-stdenv-linux.drv'...
/nix/store/9la4fzir4ciwrflh2j0klfg662xhw9bd-bash-4.4-p19
/nix/store/svg08syvxgla0x0j44ms7q6jr17jxwm3-stdenv-linux
/nix/store/3zn4qk8n3sskiqinp7q0vwz1x4s4h0ak-texinfo-6.5
```
