From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.22 -> 8.2.24
Date: Fri, 20 Apr 2018 11:25:48 +0000
Message-ID: <39221.c383067132@nixpkgs.nixlore.dev>
In-Reply-To: <39221@nixpkgs.nixlore.dev>
References: <39221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39221#issuecomment-383067132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39221&attempt_id=bd6dabb4-1f41-4a05-b026-ca38b0044e5b)

Attempted: ircdHybrid

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -d /nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24/var/run
make[2]: Leaving directory '/private/tmp/nix-build-ircd-hybrid-8.2.24.drv-0/ircd-hybrid-8.2.24'
make[1]: Leaving directory '/private/tmp/nix-build-ircd-hybrid-8.2.24.drv-0/ircd-hybrid-8.2.24'
postinstall
post-installation fixup
gzipping man pages under /nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24/lib  /nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24/bin
patching script interpreter paths in /nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24
/nix/store/hmi6avwd88kgxy0d3xydbjdkrhvxkxzc-ircd-hybrid-8.2.24
```
