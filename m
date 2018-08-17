From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.23 -> 4.1.24
Date: Fri, 17 Aug 2018 03:48:17 +0000
Message-ID: <45176.c413749685@nixpkgs.nixlore.dev>
In-Reply-To: <45176@nixpkgs.nixlore.dev>
References: <45176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45176#issuecomment-413749685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45176&attempt_id=cedef0f7-262e-4358-a1c3-84abc336231d)

Attempted: nsd

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/sbin
patching script interpreter paths in /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24
/nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
moving /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/sbin/* to /nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24/bin
/nix/store/ks0jadxqb96lvgzq79jb80hqgk8mc5sp-nsd-4.1.24
```
