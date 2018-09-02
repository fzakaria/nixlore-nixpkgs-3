From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gettext-tools: init at 1.0.8
Date: Sun, 02 Sep 2018 03:57:23 +0000
Message-ID: <45926.c417903266@nixpkgs.nixlore.dev>
In-Reply-To: <45926@nixpkgs.nixlore.dev>
References: <45926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45926#issuecomment-417903266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45926&attempt_id=5cf30e01-18a9-4eab-a354-91b76cbd772c)

Attempted: deepin.deepin-gettext-tools

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8
/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/bin/deepin-policy-ts-convert: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/bin/deepin-desktop-ts-convert: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/update_pot.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python"
/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/generate_mo.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8...
wrapping `/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/bin/deepin-policy-ts-convert'...
wrapping `/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/generate_mo.py'...
wrapping `/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8/lib/deepin-gettext-tools/update_pot.py'...
/nix/store/l5h5cdyaalz96fkbkwmkl10hgf31mims-deepin-gettext-tools-1.0.8
```
