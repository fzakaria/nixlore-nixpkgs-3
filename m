From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.14.0 -> 3.14.2
Date: Fri, 23 Mar 2018 00:24:43 +0000
Message-ID: <37678.c375500268@nixpkgs.nixlore.dev>
In-Reply-To: <37678@nixpkgs.nixlore.dev>
References: <37678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37678#issuecomment-375500268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37678&attempt_id=ba64771f-66e8-401f-a0f0-ac98bc697002)

Attempted: mopidy-iris

Partial log (click to expand)
```
cannot build derivation '/nix/store/j1d5z8bk053vqd3sls0wbs8n15p3r7bz-gst-plugins-good-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xz4lrlhr5sswxvq6nbcwf45d7jhr4203-gtk+3-3.22.29.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/02nrmp7qm6503l0ia9yrnw8mcyrd7ilg-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5727ibzk572xkxxal9xmxlanbm8djpv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/236g4q7l15n579ppllbi281w66qa4s96-gst-plugins-bad-1.12.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6yr6askhm4ah4h32ra1fmbkzyyia28k5-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iszv6s17mvpl5zin0fxs5hvz9vvq42j1-mopidy-2.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z9dyk0m200152bz75kzzlbxpi2ddpsa4-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/59kd0rnq93r4x1jailax9m12afar3klv-Mopidy-Iris-3.14.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/59kd0rnq93r4x1jailax9m12afar3klv-Mopidy-Iris-3.14.2.drv' failed
```
