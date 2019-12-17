From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda doesn't build in master
Date: Tue, 17 Dec 2019 00:02:19 +0000
Message-ID: <57746.c566306198@nixpkgs.nixlore.dev>
In-Reply-To: <57746@nixpkgs.nixlore.dev>
References: <57746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57746#issuecomment-566306198
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion I'm trying to get Agda on my machine.

Now I have another problem, actually:
```
$ nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [pkgs.Agda])"
these derivations will be built:
  /nix/store/nbzbrpwcmjnyskaap3l4dam0hl4y4dqr-ghc-8.6.5-with-packages.drv
these paths will be fetched (0.02 MiB download, 0.07 MiB unpacked):
  /nix/store/39zv57d49r1ni3j37i3y0853hl9636a1-hook
  /nix/store/npsin1jlnzs5sqxpsv2mk5gbnm4hk4kr-stdenv-linux
  /nix/store/qs2d0qdz2qn07f3llrb5hcnbwf68s67l-hook
  /nix/store/scfjsk8iyf17aw3bs159mrrxq5gfhrf1-lndir-1.0.3
copying path '/nix/store/qs2d0qdz2qn07f3llrb5hcnbwf68s67l-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/scfjsk8iyf17aw3bs159mrrxq5gfhrf1-lndir-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/39zv57d49r1ni3j37i3y0853hl9636a1-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/npsin1jlnzs5sqxpsv2mk5gbnm4hk4kr-stdenv-linux' from 'https://cache.nixos.org'...
error: getting attributes of path '/nix/store/81ikflgpwzgjk8b5vmvg9gaw9mbkc86k-compress-man-pages.sh': No such file or directory
```
