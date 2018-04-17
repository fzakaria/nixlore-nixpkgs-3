From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.90.1 -> 4.91
Date: Tue, 17 Apr 2018 10:17:34 +0000
Message-ID: <39053.c381935925@nixpkgs.nixlore.dev>
In-Reply-To: <39053@nixpkgs.nixlore.dev>
References: <39053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39053#issuecomment-381935925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39053&attempt_id=4c8acc0f-6286-4494-bdae-f7c515426150)

Attempted: exim

Partial log (click to expand)
```
gzipping man pages under /nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/bin
patching script interpreter paths in /nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91
/nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91...
/nix/store/a46wb071z0qvibyqfqy8qd698dh6flmg-exim-4.91
```
