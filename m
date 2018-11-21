From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Imager: init at 1.006
Date: Wed, 21 Nov 2018 01:40:58 +0000
Message-ID: <50620.c440496775@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620#issuecomment-440496775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50620&attempt_id=1ee0f248-939f-49ee-aacc-c7276dd518fe)

Attempted: perlPackages.Imager

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncmgpk0fswjb6jrq2cb7schza10ixj21-perl5.28.0-Imager-1.006/lib
patching script interpreter paths in /nix/store/ncmgpk0fswjb6jrq2cb7schza10ixj21-perl5.28.0-Imager-1.006
checking for references to /build in /nix/store/ncmgpk0fswjb6jrq2cb7schza10ixj21-perl5.28.0-Imager-1.006...
shrinking RPATHs of ELF executables and libraries in /nix/store/rhwdjw0w4rpq70wviky0slbm63l26yg8-perl5.28.0-Imager-1.006-devdoc
gzipping man pages under /nix/store/rhwdjw0w4rpq70wviky0slbm63l26yg8-perl5.28.0-Imager-1.006-devdoc/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rhwdjw0w4rpq70wviky0slbm63l26yg8-perl5.28.0-Imager-1.006-devdoc
checking for references to /build in /nix/store/rhwdjw0w4rpq70wviky0slbm63l26yg8-perl5.28.0-Imager-1.006-devdoc...
/nix/store/ncmgpk0fswjb6jrq2cb7schza10ixj21-perl5.28.0-Imager-1.006
```
