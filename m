From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 17:55:13 +0000
Message-ID: <87083.rc420982648@nixpkgs.nixlore.dev>
In-Reply-To: <87083.patch.2f3d37659570@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev> <87083.patch.2f3d37659570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#discussion_r420982648
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix b/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
> @@ -0,0 +1,74 @@
> +# Copyright 1999-2015 Gentoo Foundation

I guess these comments need to be adjusted.
