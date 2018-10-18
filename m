From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.32.0 -> 1.34.0
Date: Thu, 18 Oct 2018 14:43:56 +0000
Message-ID: <48666.c431036605@nixpkgs.nixlore.dev>
In-Reply-To: <48666@nixpkgs.nixlore.dev>
References: <48666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48666#issuecomment-431036605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48666&attempt_id=b9b864c8-fb18-4555-83c6-9dbf1e9cd80d)

Attempted: nghttp2

Partial log (click to expand)
```
cannot build derivation '/nix/store/15cmf158q2d2m8kchm4c7hsr9d04ly4d-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n3l61aqhxyhjr3xkisx5vvi545vzcqp8-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i582qicviz5vdixpf542jgvi9gvc5d91-stdenv-darwin.drv': 41 dependencies couldn't be built
cannot build derivation '/nix/store/5wz253fxiwclz3vi23jarq3hri03j3xv-c-ares-1.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/000m8059pa7pj8lmzzwiklkqcbj73sni-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bz79jzn6f3f4dgi8q7hklwpmjy19mwh8-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l08jjzb9a20ipvkh5zhg2kvvkacygc64-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bf7512yl89ql16hwssjn12frm7vi6ij9-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/a7a1c2sqn8vvzq9qm80cxx4w9nr28z70-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/a7a1c2sqn8vvzq9qm80cxx4w9nr28z70-nghttp2-1.34.0.drv' failed
```
