From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-editors: 2018.2 -> 2018.3
Date: Tue, 27 Nov 2018 14:21:45 +0000
Message-ID: <51108.c442074971@nixpkgs.nixlore.dev>
In-Reply-To: <51108@nixpkgs.nixlore.dev>
References: <51108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51108#issuecomment-442074971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51108&attempt_id=c4e7e8b4-0c73-40ad-ab62-f85cffd9b39c)

Attempted: jetbrains.pycharm-community

Partial log (click to expand)
```
shrinking /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/pycharm-community-2018.3/jre64/bin/servertool
shrinking /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/pycharm-community-2018.3/jre64/bin/pack200
strip is hashed (/nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip)
stripping (with command strip and flags -S) in /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/libexec  /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/bin
patching script interpreter paths in /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3
/nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/pycharm-community-2018.3/bin/pycharm.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/pycharm-community-2018.3/bin/format.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3/pycharm-community-2018.3/bin/inspect.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3...
/nix/store/m6vv692x12wrrndfiina5kq6z5cm6wn2-pycharm-community-2018.3
```
