From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler 0.61: patch against CVE-2018-13988
Date: Sun, 02 Sep 2018 00:26:16 +0000
Message-ID: <45916.c417896406@nixpkgs.nixlore.dev>
In-Reply-To: <45916@nixpkgs.nixlore.dev>
References: <45916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45916#issuecomment-417896406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45916&attempt_id=be5e297b-01a2-40d1-b451-896e82b80c85)

Attempted: poppler_0_61

Partial log (click to expand)
```
cannot build derivation '/nix/store/r12d0sf3cr7yrspmkhng0l93p6rmbqcr-apple-framework-CoreText.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bhv5igi2kn2g6y6c4ciln2k8myx0nzfl-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9szq98ajpcsqmfl4fack7kh4if3sxkid-apple-framework-ApplicationServices.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bhsybg064470idyz9j8cdffgd3gknfwa-apple-framework-CoreVideo.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kcn1qnc0964b6y8s15q3v0izpsmx3nm2-apple-framework-Foundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/32lmb4ra8ji6j9k7bz89zgm5gwk4lrhb-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2ahf3q8x9cnqbz7nc2lhjfjm7i06dgwl-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5c23vjv4z7704k9wxhncz8hy8pv6qdyg-cairo-1.15.12.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/ib79kdyni9mmwbrx6dq57327l6cjvbpg-poppler-glib-0.61.0.drv': 14 dependencies couldn't be built
error: build of '/nix/store/ib79kdyni9mmwbrx6dq57327l6cjvbpg-poppler-glib-0.61.0.drv' failed
```
