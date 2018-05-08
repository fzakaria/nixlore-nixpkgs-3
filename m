From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:30:53 +0000
Message-ID: <35482.c387311703@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387311703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=61db2318-9589-4ee9-8d7a-b53e2f6557c0)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
copying path '/nix/store/y9qb0d91hqbzfpbyj6dni4dvr615g5a2-apple-framework-Carbon' from 'https://cache.nixos.org'...
copying path '/nix/store/adzfilxh0kbf997f2lra7fq9zb7qnhyr-apple-framework-AudioUnit' from 'https://cache.nixos.org'...
copying path '/nix/store/svzj6cghlv8racrv60lzb1qnp6i091hx-apple-framework-AudioToolbox' from 'https://cache.nixos.org'...
copying path '/nix/store/lps88rxfw6ys98yajnszy5h4kgd7wnv4-apple-framework-AppKit' from 'https://cache.nixos.org'...
copying path '/nix/store/jqy9pna6kb19wxfw4cjim7ajvqc5487k-apple-framework-Cocoa' from 'https://cache.nixos.org'...
copying path '/nix/store/abldjv9ykqqsgh8pax2imv5g2aa3k8zb-SDL-1.2.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w4xpcvgnnw16y4ij9l2wvwdriynpgdh9-smpeg-svn390' from 'https://cache.nixos.org'...
copying path '/nix/store/6sbwx27x5xb65pcs1675cmdy2dvnm9ka-SDL_mixer-1.2.12' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/ai7li3dd08jrqcbpzisrzmi4y6pfsnvq-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ai7li3dd08jrqcbpzisrzmi4y6pfsnvq-rrootage-0.23a.drv', '/nix/store/cxj0wcz35ih42p5simdnaiyk6pj4q4ak-bulletml-0.0.6.drv' failed
```
