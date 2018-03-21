From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.twm: 1.0.9 -> 1.0.10
Date: Wed, 21 Mar 2018 11:19:52 +0000
Message-ID: <37550.c374904749@nixpkgs.nixlore.dev>
In-Reply-To: <37550@nixpkgs.nixlore.dev>
References: <37550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37550#issuecomment-374904749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37550&attempt_id=ebbcb50a-4730-4cff-b0ec-f345cefcd918)

Attempted: xorg.twm

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-twm-1.0.10.drv-0/twm-1.0.10'
make[1]: Leaving directory '/private/tmp/nix-build-twm-1.0.10.drv-0/twm-1.0.10'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/hdsfxazkh3znzq4r988p6s7114k5b8v8-twm-1.0.10/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdsfxazkh3znzq4r988p6s7114k5b8v8-twm-1.0.10/bin
patching script interpreter paths in /nix/store/hdsfxazkh3znzq4r988p6s7114k5b8v8-twm-1.0.10
/nix/store/hdsfxazkh3znzq4r988p6s7114k5b8v8-twm-1.0.10
```
