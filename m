From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 03:34:56 +0000
Message-ID: <45432.c414898735@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414898735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=eebd2121-4cbe-41a3-a86b-ee9b48d5a662)

Attempted: texlive.bin

Partial log (click to expand)
```
shrinking /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/bin/tex2xindy
gzipping man pages under /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/lib  /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/bin
patching script interpreter paths in /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018
/nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/share/texmf-dist/scripts/xindy/xindy.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
/nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/share/texmf-dist/scripts/xindy/texindy.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
/nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/bin/texindy: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
/nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018/bin/xindy: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/cr9xjxkfgmm7fsznfxapqvwkgz1zmr51-texlive-xindy.bin-2018...
```
