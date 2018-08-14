From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Tue, 14 Aug 2018 17:12:36 +0000
Message-ID: <44767.c412947144@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-412947144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=0a6a53a8-f851-4306-bec5-609dd60b0fd1)

Attempted: stdenv

Partial log (click to expand)
```
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i7vcsw4p6n51b72a12ysp5j31579wkd3-patch-2.7.6
shrinking /nix/store/i7vcsw4p6n51b72a12ysp5j31579wkd3-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/i7vcsw4p6n51b72a12ysp5j31579wkd3-patch-2.7.6/share/man/
/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip and flags -S) in /nix/store/i7vcsw4p6n51b72a12ysp5j31579wkd3-patch-2.7.6/bin
checking for references to /build in /nix/store/i7vcsw4p6n51b72a12ysp5j31579wkd3-patch-2.7.6...
building '/nix/store/5jdn6gdk2q4rk3b6svx7aqbyal0d83x3-stdenv-linux.drv'...
/nix/store/fjxk3k59n102sqs572kkspdjy303kv45-stdenv-linux
```
