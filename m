From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Wed, 08 Jan 2020 01:32:27 +0000
Message-ID: <11558.c571851623@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-571851623
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outside of needing `ibus-setup` and all the other non-declarative stuff right now...
This seems to work fine for me.

Language tested: Japanese (Hiragana)
Apps tested:
LibreOffice, Chromium, GitKraken, GtkPerf (gtk2), Firefox, Kitty (https://github.com/kovidgoyal/kitty/issues/469#issuecomment-419406438).

[This](https://github.com/evanjs/nixos_cfg/blob/3beba9b17031f0da7b55c603d1de903d3e34b2c3/modules/i18n/ibus.nix) is all I have in terms of ibus configuration at the moment.

Happy to test any other applications or languages, or have any of this confirmed by other ibus users.


- system: `"x86_64-linux"`
- host os: `Linux 5.4.8, NixOS, 19.09.1778.db3e8325a9b (Loris)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.1`
- channels(root): `"nixos-19.09.1778.db3e8325a9b"`
- channels(evanjs): `""`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
