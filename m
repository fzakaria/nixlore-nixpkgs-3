From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Fri, 27 Nov 2020 09:33:56 +0000
Message-ID: <73564.rc531482832@nixpkgs.nixlore.dev>
In-Reply-To: <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r531482832
X-GitHub-Login: SuperSandro2000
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

```suggestion
, gdk-pixbuf, nss, nspr, libXScrnSaver, alsaLib, udev, libGL
```
