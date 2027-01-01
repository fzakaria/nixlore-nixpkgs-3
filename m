From: "port22exposed" <port22exposed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ida-pro: 9.2.250908 -> 9.5.261026
Date: Fri, 01 Jan 2027 20:57:35 +0000
Message-ID: <599610.rc5118864181@nixpkgs.nixlore.dev>
In-Reply-To: <599610.patch.f281f503df01@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev> <599610.patch.f281f503df01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610#discussion_r5118864181
X-GitHub-Login: port22exposed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101205735.r5EGNlHtKlWtEHPD2U-pChIjXjy7z4XQre52I2OGNXU@z>

> diff --git a/pkgs/by-name/id/ida-pro/linux.nix b/pkgs/by-name/id/ida-pro/linux.nix
> @@ -0,0 +1,187 @@
> [...]
> +    version
> +    src
> +    meta
> +    ;
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  desktopItem = pkgs.makeDesktopItem {

The Icon field is omitted from the XDG desktop file for Linux which results in it showing up in the application launcher with no Icon.
