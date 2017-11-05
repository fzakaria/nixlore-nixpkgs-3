From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Fonts
Date: Sun, 05 Nov 2017 00:42:59 +0000
Message-ID: <13225.c341940674@nixpkgs.nixlore.dev>
In-Reply-To: <13225@nixpkgs.nixlore.dev>
References: <13225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13225#issuecomment-341940674
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a place I can find the old fonts article? The [current fonts article](https://nixos.wiki/wiki/Fonts) consists of the following:

> **What font names can be used in `fonts.fontconfig.defaultFonts.monospace`?**
> Those that fontconfig will understand. This can be queried from a font file using `fc-query`.
> ```bash
> cd /nix/var/nix/profiles/system/sw/share/X11-fonts
> fc-query DejaVuSans.ttf | grep '^\s\+family:' | cut -d'"' -f2
> ```

Which doesn't make any sense to me as n00b.
