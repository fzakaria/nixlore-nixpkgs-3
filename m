From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 22:31:05 +0000
Message-ID: <42932.c402310588@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402310588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=0e57061a-826c-4399-8965-7aa1d2a104c8)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0/libexec/code
shrinking /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0/libexec  /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0/bin
checking for references to /build in /nix/store/m7rga8yvy8kzw231qwggly2sbkvqkllc-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ycw5mdmk0kksyhj2kn7s3j3hplsdd289-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/ycw5mdmk0kksyhj2kn7s3j3hplsdd289-findutils-4.6.0-info...
building '/nix/store/ril503ayg0jgabwa2w6p572hrzn63790-stdenv-linux.drv'...
```
