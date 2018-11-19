From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-sipe: 1.23.3 -> 1.24.0
Date: Mon, 19 Nov 2018 02:09:37 +0000
Message-ID: <50658.c439750887@nixpkgs.nixlore.dev>
In-Reply-To: <50658@nixpkgs.nixlore.dev>
References: <50658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50658#issuecomment-439750887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50658&attempt_id=381ba379-4cb1-4a94-be00-205f6f025447)

Attempted: pidgin-sipe

Partial log (click to expand)
```
cannot build derivation '/nix/store/lhi61x5d4n8v8h3r8qk1cnkmbxgi1kgh-gupnp-1.0.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rhi8s7i73j05v1lvv3ksp0i972blgyxj-sratom-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b8hl7k4mg5f4lh7mj5fa1mq645pdx540-gupnp-igd-0.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/57ca7wx7aazlxwqmvykl9z6cv1msllj1-lilv-0.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dmdjccfp182xz9a4l9f8aq61avgwimpv-libnice-0.1.14.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wm54fz8pmrr8f2fhb32r7nnjihk7d347-gst-plugins-bad-1.14.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/srshic6njrsm4fjsbb7rrxl9gv918f2x-farstream-0.2.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/hnip1a85b4i2fxrryk3kvi1x11q8r9zy-pidgin-2.13.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/h6qs4irva1bcs6zwniwjv7ryxy03q1l4-pidgin-sipe-1.24.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h6qs4irva1bcs6zwniwjv7ryxy03q1l4-pidgin-sipe-1.24.0.drv' failed
```
