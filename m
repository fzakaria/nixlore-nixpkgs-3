From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Sat, 22 Oct 2016 07:13:24 +0000
Message-ID: <19667.rc84571889@nixpkgs.nixlore.dev>
In-Reply-To: <19667.rc84571829@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev> <19667.rc84571829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#discussion_r84571889
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/oblogout/oblogout-0.2-fixes.patch b/pkgs/tools/X11/oblogout/oblogout-0.2-fixes.patch
> @@ -0,0 +1,69 @@
> [...]
> ++        else:
> ++            logger.error("Invalid config file: %s" % config)
> ++            return 1
> + 
> +     # If debug mode is enabled, output debug messages
> +     if verbose:
> +diff -urN oblogout.orig/data/oblogout.conf oblogout/data/oblogout.conf
> +--- oblogout.orig/data/oblogout.conf	2009-04-11 09:14:27.000000000 -0300

ok. this configuration is used, when "--local" flag is passed.
