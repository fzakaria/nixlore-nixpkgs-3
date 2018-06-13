From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Riemann-tools: 0.2.6 -> 0.2.13
Date: Wed, 13 Jun 2018 16:27:54 +0000
Message-ID: <41927.c397001675@nixpkgs.nixlore.dev>
In-Reply-To: <41927@nixpkgs.nixlore.dev>
References: <41927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41927#issuecomment-397001675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41927&attempt_id=4392d87a-5c63-432f-8f1d-9ee55dd1f48c)

Attempted: riemann-tools

Partial log (click to expand)
```
cannot build derivation '/nix/store/vrahvlpbrchapkiqj00gfbpg4g8allkj-ruby-2.4.4.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4znhr33ks6mkidgfjlwpgm35xk9z620q-bundler-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ph30bx79vsg52z89k6ii316qcz6ifr5c-ruby2.4.4-beefcake-1.0.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jldg6ahk5shjbjf7a2bp6qwk4xpxvy2x-ruby2.4.4-json-1.8.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ji3by1h16ljppvwfxjrjqf0k3d6v80xp-ruby2.4.4-mtrc-0.0.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mx4y62s5sf3zkycfky7b4ckj4cylay72-ruby2.4.4-trollop-2.1.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sip8fxm75bkmrm4bffayc7y6ckr8h0fc-ruby2.4.4-riemann-client-0.2.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/11y5a0sq86g9rsnxhxxnyv61kbg9xlvz-ruby2.4.4-riemann-tools-0.2.13.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/clvd5cf83syrimafr1j8d5lb2y919lb5-riemann-tools-0.2.6.drv': 11 dependencies couldn't be built
error: build of '/nix/store/clvd5cf83syrimafr1j8d5lb2y919lb5-riemann-tools-0.2.6.drv' failed
```
