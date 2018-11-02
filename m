From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2018e -> 2018g
Date: Fri, 02 Nov 2018 01:55:03 +0000
Message-ID: <49625.c435245988@nixpkgs.nixlore.dev>
In-Reply-To: <49625@nixpkgs.nixlore.dev>
References: <49625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49625#issuecomment-435245988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49625&attempt_id=1c43ccb3-08e5-420a-8ba2-b1fc6fa83950)

Attempted: tzdata

Partial log (click to expand)
```
gzipping man pages under /nix/store/vybllas3gfj6hmpvyk7rgbh48kxwmm03-tzdata-2018g-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vybllas3gfj6hmpvyk7rgbh48kxwmm03-tzdata-2018g-man
checking for references to /build in /nix/store/vybllas3gfj6hmpvyk7rgbh48kxwmm03-tzdata-2018g-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vnhymg1v753izv51yanlsirycn653hrz-tzdata-2018g-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnhymg1v753izv51yanlsirycn653hrz-tzdata-2018g-dev/lib
patching script interpreter paths in /nix/store/vnhymg1v753izv51yanlsirycn653hrz-tzdata-2018g-dev
checking for references to /build in /nix/store/vnhymg1v753izv51yanlsirycn653hrz-tzdata-2018g-dev...
/nix/store/zv6kq9kc823vdmd47c2fkmzmhrfll2gw-tzdata-2018g
```
