From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: init at 0.6.3 for Coq 8.8
Date: Wed, 02 May 2018 17:30:04 +0000
Message-ID: <39869.c386057191@nixpkgs.nixlore.dev>
In-Reply-To: <39869@nixpkgs.nixlore.dev>
References: <39869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39869#issuecomment-386057191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39869&attempt_id=1c5437d3-bb31-424e-8c52-1e0696225e78)

Attempted: coqPackages_8_8.dpdgraph

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/79rqr9snszm600bmw9b5czciaxnn36rz-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/bys9901l3gqpnfizv8s2wcyqp358s0m7-camlp5-7.05.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hcbpw77wdgw2h8732jp86ni21sk57hg0-ocaml-findlib-1.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vvc1l3a2dw5mjxjm4vwz48jj4pzdxnid-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vj8l9fg2vknc565g8zqzi4xmfhpns590-coq-8.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cqbqcr8ihrpqa1lp1p3wbhcxhgwayly1-ocamlgraph-1.8.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4888jdkgrmnyr1cih8kvyss06crqi68a-coq8.8-dpdgraph-0.6.3.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4888jdkgrmnyr1cih8kvyss06crqi68a-coq8.8-dpdgraph-0.6.3.drv' failed
```
