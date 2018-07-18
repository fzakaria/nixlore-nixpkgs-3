From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: 1.3.1 -> 1.3.3
Date: Wed, 18 Jul 2018 13:17:14 +0000
Message-ID: <43734.c405926639@nixpkgs.nixlore.dev>
In-Reply-To: <43734@nixpkgs.nixlore.dev>
References: <43734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43734#issuecomment-405926639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43734&attempt_id=8dbf5311-c1eb-48d4-bb5b-792221e90e84)

Attempted: rcm

Partial log (click to expand)
```
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 man/rcrc.5 '/nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3/share/man/man5'
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/mkdir -p '/nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3/share/man/man7'
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 man/rcm.7 '/nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3/share/man/man7'
make[1]: Leaving directory '/private/tmp/nix-build-rcm-1.3.3.drv-0/rcm-1.3.3'
post-installation fixup
gzipping man pages under /nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3/bin
patching script interpreter paths in /nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3
/nix/store/q5zdswbz6n8klklylsqk49l43wx3qjkp-rcm-1.3.3
```
