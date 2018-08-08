From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.1.0 -> 5.1.1
Date: Wed, 08 Aug 2018 21:18:02 +0000
Message-ID: <44730.c411555660@nixpkgs.nixlore.dev>
In-Reply-To: <44730@nixpkgs.nixlore.dev>
References: <44730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44730#issuecomment-411555660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44730&attempt_id=eda03c48-4878-47bc-a37b-6b39845c851e)

Attempted: pacman

Partial log (click to expand)
```
shrinking /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/bin/testpkg
shrinking /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/bin/vercmp
shrinking /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/lib/libalpm.so.11.0.1
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/lib  /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/bin
patching script interpreter paths in /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1
/nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/bin/makepkg-template: interpreter directive changed from "/usr/bin/perl" to "/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl"
/nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1/share/makepkg/lint_config.sh: interpreter directive changed from "/usr/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1...
/nix/store/h5v0krq6kh6r2ln78axin6v2vl5s5mjy-pacman-5.1.1
```
