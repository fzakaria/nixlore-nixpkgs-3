From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 08:18:39 +0000
Message-ID: <42631.c400584406@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400584406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=66096681-4269-409e-80ff-53d8ad4e078f)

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
building of '/nix/store/mvvck3nk30bpfpj17ri4s6j0qjkp25vy-firefox-unwrapped-61.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qdpann0fkyh4xampwbqw95sb5wwdi5r4-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qdpann0fkyh4xampwbqw95sb5wwdi5r4-firefox-61.0.drv' failed
```
