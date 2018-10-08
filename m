From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.06.0->18.10.0
Date: Mon, 08 Oct 2018 18:59:38 +0000
Message-ID: <48067.c427944165@nixpkgs.nixlore.dev>
In-Reply-To: <48067@nixpkgs.nixlore.dev>
References: <48067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48067#issuecomment-427944165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48067&attempt_id=f6468e77-dc4b-476d-8c16-2b1115d6715b)

Attempted: limesuite

Partial log (click to expand)
```
copying path '/nix/store/d28gw3la3xbbxigi6i6y1j44980vv39s-libXt-1.1.5-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/bkwjzxxhml9wb60626i0465rxdmbdvqc-libXft-2.3.2-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/9qb409zf17kr9kjlk440qwnw68a8zmqi-mesa-noglu-18.2.1-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/nvsvhwsfhgld8b61a9xkcwv79911anyj-xlibs-wrapper' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/55yf5fbjsd2zbz2nfbkqhzwp30904l5d-libGL-1.0.0-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/4w1fva01r7295085h2ba6wglvdpg5kyf-glu-9.0.0-dev' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/x464qfk6ppyrjk99m0sfbpg65vxiwfzb-libGLU-combined' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/zsla5hf2wp3gdh37sgjz58jhh9amw8gj-fltk-1.3.4' from 'https://nix-cache.s3.amazonaws.com'...
cannot build derivation '/nix/store/6bgr5br3fzf44shz33aq1j6wjwihgw9j-limesuite-18.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6bgr5br3fzf44shz33aq1j6wjwihgw9j-limesuite-18.10.0.drv' failed
```
