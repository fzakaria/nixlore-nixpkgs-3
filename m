From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: init at 2018-02-09
Date: Wed, 28 Feb 2018 12:48:42 +0000
Message-ID: <34840.c369229243@nixpkgs.nixlore.dev>
In-Reply-To: <34840@nixpkgs.nixlore.dev>
References: <34840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34840#issuecomment-369229243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34840&attempt_id=3cf954e9-250d-4dad-bd53-387d05527866)

Partial log (click to expand)
```
shrinking /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/bin/uutils-ls
shrinking /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/bin/uutils-sort
shrinking /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/bin/uutils-id
shrinking /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/lib/uutils-libstdbuf.so
gzipping man pages under /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/lib  /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09/bin 
patching script interpreter paths in /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09
checking for references to /tmp/nix-build-uutils-coreutils-2018-02-09.drv-0 in /nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09...
/nix/store/0qw6s99jjvxrfscplh1h16zq9cp3jjwg-uutils-coreutils-2018-02-09
```
