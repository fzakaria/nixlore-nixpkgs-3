From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 02:21:30 +0000
Message-ID: <50527.c439752545@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439752545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=0a9ac3a3-ed2a-440f-af56-8ef578b7ef4b)

Attempted: glib, meson, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/v63haq0fj0l3sfcx1dkqimfpmhbnji11-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xnqwzshd2asv9i071ff1mwszxaw6zv66-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9s0gz1znxm58ccw27ag6nk1i2paxqvk6-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/czbs24hc7yilyc8sw47vr8j7xfk829f6-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4mhz75b5m8k8flz8va6f9kpmw0ayakvn-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/yv7fwsd2vyg3bjjkrfhwp5x6al2zqmd9-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4slmafmd1nxh71smpibc79hq7hxkxna4-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/i1kclcx3sy506p17dlgr32gqr6zipca1-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kgqzr5vsil4ak8rgxh0bcc31dbcr80vf-meson-0.48.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/9s0gz1znxm58ccw27ag6nk1i2paxqvk6-ninja-1.8.2.drv', '/nix/store/kgqzr5vsil4ak8rgxh0bcc31dbcr80vf-meson-0.48.2.drv', '/nix/store/z91kldqyf6fjy2fiwkd3b280r1yw7bbq-glib-2.56.0.drv' failed
```
