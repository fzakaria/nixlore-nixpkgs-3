From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-git: 0.8.10 -> 0.8.11
Date: Thu, 01 Mar 2018 14:37:03 +0000
Message-ID: <36144.c369611249@nixpkgs.nixlore.dev>
In-Reply-To: <36144@nixpkgs.nixlore.dev>
References: <36144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36144#issuecomment-369611249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36144&attempt_id=96867446-d468-4630-baf6-29a263d62958)

Partial log (click to expand)
```
cannot build derivation '/nix/store/18gb45ps4y6s9wxv3z7fd7f2qdckvs7n-apple-framework-CoreText.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2zrxrvqykb1n4iaxcjf9fhgsz64k282q-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y4hy3hqynxy3zgd4cyll5b3k6zcg2h7a-python2.7-mock-2.0.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/j29vhhhncyixzaknjsa5k0lv5psrp0bl-python2.7-pytest-3.4.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/0vxdw66d14xph1ack9fwzq603z7yz0g2-apple-framework-ApplicationServices.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/j3r86hax3icynii16ns1ii99qf5bigfn-python2.7-geventhttpclient-1.3.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/r77qvswpjhbskqriqvd1c93qvn1hixvw-python2.7-dulwich-0.18.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/v86nqcpr2lfmlc7wncy8iipf1dpsbgj2-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fq3f2fqrssij0hmbfgkw1pc7x77w8ds3-mercurial-4.5.drv': 11 dependencies couldn't be built
error: build of '/nix/store/fq3f2fqrssij0hmbfgkw1pc7x77w8ds3-mercurial-4.5.drv' failed
```
