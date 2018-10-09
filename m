From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.50 -> 0.6.54
Date: Tue, 09 Oct 2018 22:26:56 +0000
Message-ID: <48112.c428374614@nixpkgs.nixlore.dev>
In-Reply-To: <48112@nixpkgs.nixlore.dev>
References: <48112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48112#issuecomment-428374614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48112&attempt_id=b15fe1b9-f244-4c63-975d-2a63689637dd)

Attempted: lightdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/lib  /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/libexec  /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/bin  /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0
checking for references to /build in /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0...
moving /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/sbin/* to /nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/iir7l9frpsp243608s37l39yg1wp3fbh-lightdm-1.28.0-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iir7l9frpsp243608s37l39yg1wp3fbh-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/iir7l9frpsp243608s37l39yg1wp3fbh-lightdm-1.28.0-dev
checking for references to /build in /nix/store/iir7l9frpsp243608s37l39yg1wp3fbh-lightdm-1.28.0-dev...
/nix/store/p67bx742y8mkl5n8alkdgvsgsdslpajq-lightdm-1.28.0
```
