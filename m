From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.33 -> 2.4.34
Date: Thu, 19 Jul 2018 00:38:55 +0000
Message-ID: <43788.c406117076@nixpkgs.nixlore.dev>
In-Reply-To: <43788@nixpkgs.nixlore.dev>
References: <43788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43788#issuecomment-406117076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43788&attempt_id=45cff5c5-78da-406c-a0ce-1c54a52eaf23)

Attempted: apacheHttpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gmzbap1x6x1v01ci9c3vklk4vknw1yn0-apache-httpd-2.4.34-dev
/nix/store/gmzbap1x6x1v01ci9c3vklk4vknw1yn0-apache-httpd-2.4.34-dev/share/build/config.nice: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gmzbap1x6x1v01ci9c3vklk4vknw1yn0-apache-httpd-2.4.34-dev/share/build/instdso.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gmzbap1x6x1v01ci9c3vklk4vknw1yn0-apache-httpd-2.4.34-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/7p5mfypfwvz75lxr1wbiq75qk4g8zrnh-apache-httpd-2.4.34-man/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7p5mfypfwvz75lxr1wbiq75qk4g8zrnh-apache-httpd-2.4.34-man
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xgwcn8793x8ldjvmin4l231rxpig67qs-apache-httpd-2.4.34-doc
/nix/store/gs6ck7x7vvkhpk18ling58plv8lqh1by-apache-httpd-2.4.34
```
