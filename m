From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dogtail: fix sniff
Date: Fri, 23 Aug 2019 16:09:36 +0000
Message-ID: <67352.rc317202196@nixpkgs.nixlore.dev>
In-Reply-To: <67352.patch.ac9d14c5ff41@nixpkgs.nixlore.dev>
References: <67352@nixpkgs.nixlore.dev> <67352.patch.ac9d14c5ff41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67352#discussion_r317202196
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
> @@ -11,6 +11,11 @@
>  , fetchurl
>  , dbus
>  , xvfb_run
> +, wrapGAppsHook
> +, pango
> +, gdk_pixbuf

This isn't referenced, and is an alias.
