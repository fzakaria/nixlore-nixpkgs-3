From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Mon, 25 Dec 2017 16:18:55 +0000
Message-ID: <32629.c353878460@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#issuecomment-353878460
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ nix-build -A haskellPackages.hspec-meta
> these derivations will be built:
>   /nix/store/6sr84x4z0ff9j0xbmm9mfxc43fkx25j4-hspec-meta-2.4.4.drv
> [snip]
> checking for references to /tmp/nix-build-hspec-meta-2.4.4.drv-0 in /nix/store/iji5cysb6cfwzddwh5maz5r31dwak172-hspec-meta-2.4.4-lib...
> cycle detected in the references of '/nix/store/ih60kbmw7wdr7ph9hg77ygn2vn1h017g-hspec-meta-2.4.4' from '/nix/store/iji5cysb6cfwzddwh5maz5r31dwak172-hspec-meta-2.4.4-lib'
>
