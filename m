From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.0 -> 0.1.1
Date: Wed, 18 Jul 2018 13:07:49 +0000
Message-ID: <43729.c405923920@nixpkgs.nixlore.dev>
In-Reply-To: <43729@nixpkgs.nixlore.dev>
References: <43729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43729#issuecomment-405923920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43729&attempt_id=cbb7a3e9-b987-433b-9f4c-4de090044f95)

Attempted: nix-index

Partial log (click to expand)
```

test result: ok. 7 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ryr5434ppi5irlymhwin6z030gw5c5jn-nix-index-0.1.1/bin
patching script interpreter paths in /nix/store/ryr5434ppi5irlymhwin6z030gw5c5jn-nix-index-0.1.1
/nix/store/ryr5434ppi5irlymhwin6z030gw5c5jn-nix-index-0.1.1/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/ryr5434ppi5irlymhwin6z030gw5c5jn-nix-index-0.1.1
```
