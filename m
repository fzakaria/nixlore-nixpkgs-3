From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dogtail: fix sniff
Date: Sun, 25 Aug 2019 11:38:49 +0000
Message-ID: <67352.rc317394094@nixpkgs.nixlore.dev>
In-Reply-To: <67352.rc317202196@nixpkgs.nixlore.dev>
References: <67352@nixpkgs.nixlore.dev> <67352.rc317202196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67352#discussion_r317394094
X-GitHub-Login: symphorien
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

fixed.
