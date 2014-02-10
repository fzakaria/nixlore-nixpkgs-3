From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Mon, 10 Feb 2014 23:08:03 +0000
Message-ID: <247.c34700170@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-34700170
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PkmX I believe noone bothered with that yet. Seems to be similar to gschemas.compiled thing.

If I understand correctly apps need `GTK_IM_MODULE_FILE` at runtime set with a path to a cached file of all immodules? If so, we should probably have an activation script for nixos when gtk is installed that would collect files. I think @vcunat said he has on TODO to do something similar for themes/icons
