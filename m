From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: 1.8.23 -> 1.8.24
Date: Fri, 26 Oct 2018 21:22:30 +0000
Message-ID: <49195.c433547231@nixpkgs.nixlore.dev>
In-Reply-To: <49195@nixpkgs.nixlore.dev>
References: <49195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49195#issuecomment-433547231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49195&attempt_id=ca9f0c99-98ad-440a-a022-d31fcf338acb)

Attempted: pcsclite

Partial log (click to expand)
```
cannot build derivation '/nix/store/l9l0ijayp3kdkjdhydfz8phifpl2y9c8-asciidoc-8.6.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9fdl31p70ibv1bwnk5x5009xfvnajh2b-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/r6mi74ax804x6gwckf8q81cafsh6xiqx-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/01gxssb52ayv9061d351zb03d0wm6di6-xar-1.6.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bgrbpq9sm6w3zfirgi5j8642j33rp4kv-MacOS_SDK-10.10.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/hacf174qvlcwwniv108drh0ydv9ln5cr-ninja-1.8.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/p27m2pmviwzzmad2xpd5irjyh5cnn38f-swift-corefoundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8v35cbz4kksz7gjyzyxh3skjy90f4b1s-apple-framework-IOKit.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3lgi4mjn1m884cvdzy2fdaj1zpv6sz6d-pcsclite-1.8.24.drv': 7 dependencies couldn't be built
error: build of '/nix/store/3lgi4mjn1m884cvdzy2fdaj1zpv6sz6d-pcsclite-1.8.24.drv' failed
```
