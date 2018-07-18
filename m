From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.1 -> 1.2.3
Date: Wed, 18 Jul 2018 23:06:26 +0000
Message-ID: <43777.c406101334@nixpkgs.nixlore.dev>
In-Reply-To: <43777@nixpkgs.nixlore.dev>
References: <43777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43777#issuecomment-406101334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43777&attempt_id=735394be-3da7-4adc-adce-f1cd2402f587)

Attempted: fwup

Partial log (click to expand)
```
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c img2fwup '/nix/store/i1i4fvra239a39wran0asylfhysklpa5-fwup-1.2.3/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.2.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.2.3.drv-0/source'
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1i4fvra239a39wran0asylfhysklpa5-fwup-1.2.3/bin
patching script interpreter paths in /nix/store/i1i4fvra239a39wran0asylfhysklpa5-fwup-1.2.3
/nix/store/i1i4fvra239a39wran0asylfhysklpa5-fwup-1.2.3/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/bash"
/nix/store/i1i4fvra239a39wran0asylfhysklpa5-fwup-1.2.3
```
