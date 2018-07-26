From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: 20170527 -> 1.3.2
Date: Thu, 26 Jul 2018 09:31:45 +0000
Message-ID: <44114.c408037564@nixpkgs.nixlore.dev>
In-Reply-To: <44114@nixpkgs.nixlore.dev>
References: <44114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44114#issuecomment-408037564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44114&attempt_id=7c80bec9-f18b-4dde-8c45-6d01046e27c3)

Attempted: cfssl

Partial log (click to expand)
```
shrinking /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin/bin/cfssl-newkey
shrinking /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin/bin/cfssl-scan
shrinking /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin/bin/maserver
shrinking /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin/bin/example
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin/bin
patching script interpreter paths in /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin
checking for references to /build in /nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/n07gxbchdbzpaf2b93wr60yydr5a3d5k-cfssl-1.3.2-bin
```
