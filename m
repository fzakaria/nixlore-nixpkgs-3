From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 17:02:00 +0000
Message-ID: <44515.c410777858@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410777858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, no mentions of 'sandbox' in `man nix-build` or `man nix-shell` or `nix --help | grep sandbox` ... while the [nixos manual](https://nixos.org/nixos/manual/index.html) only uses the term once in the context of `nixos-rebuild` which does not apply here.

See `man nix.conf`.

> re: `patchShebangs` ... I see it mentioned [here](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) ... am I expected to explicitly run it on any script that the build will call, in this case `util/test_fnvsum.py`?

Yep. Usually, grepping nixpkgs will find you a good example of use.
