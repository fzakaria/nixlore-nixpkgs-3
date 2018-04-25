From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.16.3 -> 2.17.0, again, installCheck
Date: Wed, 25 Apr 2018 02:20:19 +0000
Message-ID: <39461.c384140353@nixpkgs.nixlore.dev>
In-Reply-To: <39461@nixpkgs.nixlore.dev>
References: <39461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39461#issuecomment-384140353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39461&attempt_id=6b8591cc-bf57-43a6-9f7f-257f5649d151)

Attempted: git

Partial log (click to expand)
```
cannot build derivation '/nix/store/vwwg2vxbfzrlafw1n98015rgadb8dg21-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/d7ijs5kcrx20skw1s8b3bw091nmwk9h7-python-2.7.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nwaqkzdy95nh7dr5x83pi4qahv5rrb22-asciidoc-8.6.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pi46npb38bjzl7kc7k4vmghipq113qkl-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hgscf1rgzz7apjybpsyg0bf26dx4s9vg-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9vbb0bzvbi44nfmgplsvg1iq9zv4r948-xmlto-0.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h02ddjanzcjfqxzn9wxj4h9xvvpjx9yf-opensp-1.5.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/v2gslcs158l2cgiq5wq32vi9dkhrdmc4-docbook2X-0.8.8.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/02qqqands456sqnck7svja3hcszs821r-git-2.17.0.drv': 23 dependencies couldn't be built
error: build of '/nix/store/02qqqands456sqnck7svja3hcszs821r-git-2.17.0.drv' failed
```
