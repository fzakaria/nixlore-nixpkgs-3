From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Wed, 25 Mar 2020 07:40:44 +0000
Message-ID: <81124.c603688328@nixpkgs.nixlore.dev>
In-Reply-To: <81124@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#issuecomment-603688328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... But we only mirror "flat" tarballs

I wonder what that is..

> So my problem with your change is that you switch away from the stable tarballs and remove the possibility for tarballs to be archived on tarballs.nixos.org.

OK, I guess there I'll be able to find other ways for my future repology improvement to check for new releases via their GitLab instance.

> > What was the original motive / reason for which you suggested to change the attribute to zathura?
> 
> You've changed the value of zathura_core.pname from "zathura-core" to "zathura". It would make sense to also rename the attribute zathura_core to zathura for consistency.

My opinion is not _that_ strong regarding this, it's just that usually, (see `neovim`'s `wrapped` and `unwrapped` derivations) there's a different suffix for the attribute of the wrapped and the unwrapped derivation. E,g to access neovim's unwrapped derivation - you can do it with `neovim.unwrapped` (implemented via `passthru`) and with `neovim-unwrapped`.
