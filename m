From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psstop: init at 1.3
Date: Mon, 30 Apr 2018 18:30:02 +0000
Message-ID: <39737.c385487407@nixpkgs.nixlore.dev>
In-Reply-To: <39737@nixpkgs.nixlore.dev>
References: <39737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39737#issuecomment-385487407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39737&attempt_id=1d4486cc-74e1-4419-b21b-cefaba2a15b2)

Attempted: psstop

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3/share/man/man1'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 psstop.1 '/nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-psstop-1.3.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3/bin
patching script interpreter paths in /nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3
/nix/store/ka2yfpzxdlxik75fj8lfy83lxc6qgj7l-psstop-1.3
```
