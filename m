From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add u2f support
Date: Mon, 25 Jun 2018 11:18:48 +0000
Message-ID: <42547.c399917666@nixpkgs.nixlore.dev>
In-Reply-To: <42547@nixpkgs.nixlore.dev>
References: <42547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42547#issuecomment-399917666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42547&attempt_id=8386d4ae-831b-46a6-a7a5-011b8cab0f48)

Attempted: firefox-wrapper

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
   Compiling gkrust-shared v0.1.0 (file:///build/firefox-60.0.2/toolkit/library/rust/shared)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
   Compiling gkrust v0.1.0 (file:///build/firefox-60.0.2/toolkit/library/rust)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/7qlpaihz16gp9gq6klxzyalvr7l0x6y0-firefox-unwrapped-60.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nxgcnajn7f3dfh33sc81lfxlwhnfram0-firefox-60.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nxgcnajn7f3dfh33sc81lfxlwhnfram0-firefox-60.0.2.drv' failed
```
