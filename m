From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sun, 25 Nov 2018 09:20:21 +0000
Message-ID: <50096.c441426581@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-441426581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=608f7323-120a-466f-91ce-d546b6549f2f)

Attempted: heroku

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2/bin
patching script interpreter paths in /nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2
/nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2/share/heroku/node_modules/heroku-cli-util/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2/share/heroku/node_modules/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2/share/heroku/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2/share/heroku/bin/heroku: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2...
/nix/store/h2xz6pak9vpszas676101dli65a8k9i3-heroku-7.18.2
```
