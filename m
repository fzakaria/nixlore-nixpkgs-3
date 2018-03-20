From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 04:35:03 +0000
Message-ID: <37406.c374471628@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374471628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=d5a1bd8e-f0bf-4a15-bf31-78ec46028803)

Attempted: apacheHttpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/kn2rm6rhdxh7vpkmn5hiywklsbfmc2kx-apache-httpd-2.4.32-dev
/nix/store/kn2rm6rhdxh7vpkmn5hiywklsbfmc2kx-apache-httpd-2.4.32-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/kn2rm6rhdxh7vpkmn5hiywklsbfmc2kx-apache-httpd-2.4.32-dev/share/build/instdso.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/kn2rm6rhdxh7vpkmn5hiywklsbfmc2kx-apache-httpd-2.4.32-dev/share/build/config.nice: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
gzipping man pages under /nix/store/i6s6kij2aa15r0rahvf8gjm308ghp7fz-apache-httpd-2.4.32-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/i6s6kij2aa15r0rahvf8gjm308ghp7fz-apache-httpd-2.4.32-man
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ngj7arz655rl88p3sk35i0n98qic1q3x-apache-httpd-2.4.32-doc
/nix/store/c6vmkvcqvymn7yb97a56bs4vp696a0zw-apache-httpd-2.4.32
```
