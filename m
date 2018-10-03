From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.6 -> 1.47.7
Date: Wed, 03 Oct 2018 18:38:26 +0000
Message-ID: <47790.c426749718@nixpkgs.nixlore.dev>
In-Reply-To: <47790@nixpkgs.nixlore.dev>
References: <47790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47790#issuecomment-426749718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47790&attempt_id=5dcad646-54f4-4305-8cea-7b697a691f94)

Attempted: help2man

Partial log (click to expand)
```
cannot build derivation '/nix/store/23dn1zpdsavjyw3l8a8wqkly7zq3hn7v-perl-5.28.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5ffna5fh4s4amjp9ayvwixcbl51n2kin-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lfjiyydg3lwqa0nw9079bdpz15n7wb50-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gmgzrnvgd345id9zv5sanjcbhin1ha3h-perl5.28.0-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9fiwa7w6x14wxvwafi3i03lvmjaq1bn5-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/f8571psf72qzf7312bnrj004q4jx2gzz-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9xjmg5gim3rnhf9bixk4q1r550p570ha-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/68disy91vxxmxg5780kfy51lqd4jpl0l-help2man-1.47.7.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7rwp7rbvm7hjpm5r3xvh8s9kzsb5zviv-help2man-1.47.7.drv': 6 dependencies couldn't be built
error: build of '/nix/store/7rwp7rbvm7hjpm5r3xvh8s9kzsb5zviv-help2man-1.47.7.drv' failed
```
