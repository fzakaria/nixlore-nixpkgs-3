From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.1 -> 2.16.2
Date: Sun, 18 Feb 2018 21:28:56 +0000
Message-ID: <35147.c366549336@nixpkgs.nixlore.dev>
In-Reply-To: <35147@nixpkgs.nixlore.dev>
References: <35147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35147#issuecomment-366549336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35147&attempt_id=42d0b9ac-3f3b-4b7e-b090-1ce44f83ab9f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/n9vfn515mbv8m15w28gzns808jvd3qnr-perl-libwww-perl-6.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/dzkslh5am8l3lwlvbvh8z6fnkyy5dz5y-linux-pam-1.3.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dpmk50rdn363qddrfhsd6byzi4p38vvg-man-db-2.7.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/aavmr7zn5w5h4pax1c3sv5v054qikngq-openssh-7.6p1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8rq86w06li6pjmmpr7qm6i842w6a0sc4-w3m-0.5.3+git20161120.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/w5d90bkqns9r0ab2agh3v5hb58vg3n6i-xmlto-0.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/2kimvi82fggb3gg7az1d7s1lk44i9hn3-opensp-1.5.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6qvbgmr9qvvkswbfh52f4gv481h68igs-docbook2X-0.8.8.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/sxz880pb4i09y8s4qlphirmzjklq0ch5-git-2.16.2.drv': 25 dependencies couldn't be built
error: build of '/nix/store/sxz880pb4i09y8s4qlphirmzjklq0ch5-git-2.16.2.drv' failed
```
