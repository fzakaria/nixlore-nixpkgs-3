From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Wed, 25 Apr 2018 01:37:57 +0000
Message-ID: <39457.c384133724@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384133724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39457&attempt_id=e0c2cbb8-29a1-4cb6-892b-8d0d3109a981)

Attempted: bash, stdenv, texinfo

Partial log (click to expand)
```
shrinking /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0/libexec/code
shrinking /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0/libexec  /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0/bin
checking for references to /build in /nix/store/95y4xlq412kmp5qrcn8ri7sm47cj88fl-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0zxyp7s97nlhz5vlwkmx4qcn870bgy29-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/0zxyp7s97nlhz5vlwkmx4qcn870bgy29-findutils-4.6.0-info...
building '/nix/store/yqz1cs8amflddj2x44j9081ciq9vh5cs-stdenv-linux.drv'...
```
