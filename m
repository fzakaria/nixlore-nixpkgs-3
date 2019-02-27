From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 03:25:12 +0000
Message-ID: <55615.rc260580447@nixpkgs.nixlore.dev>
In-Reply-To: <55615.rc260579013@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.rc260579013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260580447
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/nrgtool_fix_my.patch b/pkgs/tools/cd-dvd/cdimgtools/nrgtool_fix_my.patch
> @@ -0,0 +1,12 @@
> +Fixes an error in nrgtool.

It's fine like this, and I meant commit this change into a local checkout of `cdimgtools` repo with this as the commit msg, and then use `git format-patch` to produce patches for the commits.
