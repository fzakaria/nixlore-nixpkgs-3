From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Thu, 11 Oct 2018 10:28:27 +0000
Message-ID: <48122.c428904707@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-428904707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48122&attempt_id=8f765623-fe3d-4771-89c6-ea508126de50)

Attempted: nixos-rebuild

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/39vrdzsyw5wax59x6rmdk7hk1n0zlxcz-nixos-rebuild.drv
these paths will be fetched (1.39 MiB download, 7.12 MiB unpacked):
  /nix/store/lyhsl93f2w3vh7rf6plfvc6agvwzfdn5-nix-2.1.3
  /nix/store/xv9i3861lzjrbmg035465y6y86i33sql-nix-2.1.3-man
copying path '/nix/store/xv9i3861lzjrbmg035465y6y86i33sql-nix-2.1.3-man' from 'https://cache.nixos.org'...
copying path '/nix/store/lyhsl93f2w3vh7rf6plfvc6agvwzfdn5-nix-2.1.3' from 'https://cache.nixos.org'...
building '/nix/store/39vrdzsyw5wax59x6rmdk7hk1n0zlxcz-nixos-rebuild.drv'...
/nix/store/qfnl0zskb5sj1br41ndvav1pi0xs718p-nixos-rebuild
```
