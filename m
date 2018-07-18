From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 12:45:24 +0000
Message-ID: <43719.c405917723@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-405917723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=bbdfa74b-a735-4d5f-8fb0-99840c69e0c5)

Attempted: npth

Partial log (click to expand)
```
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/mkdir -p '/nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6/share/aclocal'
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 npth.m4 '/nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6/share/aclocal'
make[2]: Leaving directory '/private/tmp/nix-build-npth-1.6.drv-0/npth-1.6'
make[1]: Leaving directory '/private/tmp/nix-build-npth-1.6.drv-0/npth-1.6'
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6/lib  /nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6/bin
patching script interpreter paths in /nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6
/nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/ky78p5ls8j4als1yv7yas7ax8wcmn4dy-npth-1.6
```
