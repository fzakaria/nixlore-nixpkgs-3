From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 03:15:36 +0000
Message-ID: <55615.rc260579013@nixpkgs.nixlore.dev>
In-Reply-To: <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260579013
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/nrgtool_fix_my.patch b/pkgs/tools/cd-dvd/cdimgtools/nrgtool_fix_my.patch
> @@ -0,0 +1,12 @@
> +Fixes an error in nrgtool.

It's usually nicer if you want a comment to just commit this into to the repo and then use `git format-patch`

##### This is just a comment, you don't need to do this
