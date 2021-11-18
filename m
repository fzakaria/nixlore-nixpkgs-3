From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Thu, 18 Nov 2021 22:42:41 +0000
Message-ID: <73564.rc752681235@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc531482832@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc531482832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r752681235
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, libXinerama, libXdamage, libICE, libXtst, libXaw, fontconfig, pango, cairo, glib, libxml2, atk, gtk3
> +, gdk-pixbuf
> +# more
> +, nss, nspr
> +, libXScrnSaver
> +, alsaLib
> +# rt?
> +, udev, libGL

d'oh sorry for leaving these in there! I do like grouping sometimes for maintainability but these are absolutely useless categories haha.  Anyway will fix.
