From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-URI: 1.73 -> 1.74
Date: Thu, 10 May 2018 16:34:30 +0000
Message-ID: <40256.c388108974@nixpkgs.nixlore.dev>
In-Reply-To: <40256@nixpkgs.nixlore.dev>
References: <40256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40256#issuecomment-388108974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40256&attempt_id=6004f3fc-0831-425a-b0b1-afe1d5eab12f)

Attempted: perlPackages.URI

Partial log (click to expand)
```
strip is /nix/store/q2aqbrb18bhmisv5kcgbddikf63ywhqg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zykragqlnyz4xr6xq4r3k62nzmqymaz-perl-URI-1.74/lib
patching script interpreter paths in /nix/store/2zykragqlnyz4xr6xq4r3k62nzmqymaz-perl-URI-1.74
checking for references to /build in /nix/store/2zykragqlnyz4xr6xq4r3k62nzmqymaz-perl-URI-1.74...
shrinking RPATHs of ELF executables and libraries in /nix/store/7gzdwzmfs5a4k2i5f2zlqrsffwflaihz-perl-URI-1.74-devdoc
gzipping man pages under /nix/store/7gzdwzmfs5a4k2i5f2zlqrsffwflaihz-perl-URI-1.74-devdoc/share/man/
strip is /nix/store/q2aqbrb18bhmisv5kcgbddikf63ywhqg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7gzdwzmfs5a4k2i5f2zlqrsffwflaihz-perl-URI-1.74-devdoc
checking for references to /build in /nix/store/7gzdwzmfs5a4k2i5f2zlqrsffwflaihz-perl-URI-1.74-devdoc...
/nix/store/2zykragqlnyz4xr6xq4r3k62nzmqymaz-perl-URI-1.74
```
