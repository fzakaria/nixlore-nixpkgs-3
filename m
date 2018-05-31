From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Thu, 31 May 2018 03:56:25 +0000
Message-ID: <41271.c393393922@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393393922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=09d3e438-3a05-468b-b969-6c618a3abbe4)

Attempted: p11-kit

Partial log (click to expand)
```
cannot build derivation '/nix/store/cqglz7zkm3gdpfs4hc8cqs2sb7bwzs8c-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3zhcpjjm858gjhv9nw1ysfg57liz58gj-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0jbds0pvq2j5p5x1wx4mdvc0vngfz5jc-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gwfzqml27a0a1cc7xilak6pi18ygs7a7-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gxvi0il12nin51k1bj024bksddssffrw-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yncliqa83szjxhf20n47861k66r8zymd-libtasn1-4.13.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/irhaj2i4sv89gkdgh0lv1z2g6z3mflm0-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/83fin93gwg71y3ndjhl8armfx2iwnqls-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8hb7s07k9bq2p5rf3r7hi1snbh7qbygg-p11-kit-0.23.11.drv': 8 dependencies couldn't be built
error: build of '/nix/store/8hb7s07k9bq2p5rf3r7hi1snbh7qbygg-p11-kit-0.23.11.drv' failed
```
