From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 10:16:56 +0000
Message-ID: <42631.c400619560@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400619560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=7c5a1eb1-0f49-4a8c-97f0-2fd201b2e386)

Attempted: firefox

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
   Compiling gkrust v0.1.0 (file:///build/firefox-61.0/toolkit/library/rust)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/bbhx2kx0jhrik63nqfh9zm9gz6a90zn1-firefox-unwrapped-61.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pbw4nldsf5bhkc0gwyg94jbzkr17c89k-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pbw4nldsf5bhkc0gwyg94jbzkr17c89k-firefox-61.0.drv' failed
```
