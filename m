From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compton, compton-git: Merge derivations and update version
Date: Wed, 29 Aug 2018 03:01:53 +0000
Message-ID: <45729.c416808123@nixpkgs.nixlore.dev>
In-Reply-To: <45729@nixpkgs.nixlore.dev>
References: <45729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45729#issuecomment-416808123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45729&attempt_id=3584e44c-630e-45f3-9c1a-cabfc2efb80f)

Attempted: compton, compton-git

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14
shrinking /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14/bin/compton
gzipping man pages under /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14/bin
patching script interpreter paths in /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14
/nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14/bin/.compton-trans-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14...
/nix/store/pzah39882zi4yw34awn4xl54wqpcxr5y-compton-0.1_beta2.5
/nix/store/rq90mh59ypjy7nxpgmyqqlx7xhjfwlhv-compton-git-2018-08-14
```
