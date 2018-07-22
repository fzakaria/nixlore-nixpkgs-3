From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.10pl1 -> 0.0.11
Date: Sun, 22 Jul 2018 01:22:07 +0000
Message-ID: <43941.c406834350@nixpkgs.nixlore.dev>
In-Reply-To: <43941@nixpkgs.nixlore.dev>
References: <43941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43941#issuecomment-406834350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43941&attempt_id=34ab9289-4785-40ed-a4b5-19d798a03eac)

Attempted: gp2c

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gp2c-0.0.11.drv-0/gp2c-0.0.11'
make[1]: Leaving directory '/private/tmp/nix-build-gp2c-0.0.11.drv-0/gp2c-0.0.11'
post-installation fixup
gzipping man pages under /nix/store/42ca8nkiwsaf1374vbyyilnswlnskhia-gp2c-0.0.11/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/42ca8nkiwsaf1374vbyyilnswlnskhia-gp2c-0.0.11/bin
patching script interpreter paths in /nix/store/42ca8nkiwsaf1374vbyyilnswlnskhia-gp2c-0.0.11
/nix/store/42ca8nkiwsaf1374vbyyilnswlnskhia-gp2c-0.0.11/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh -e"
```
