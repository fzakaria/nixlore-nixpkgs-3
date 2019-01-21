From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Mon, 21 Jan 2019 09:22:55 +0000
Message-ID: <53695.rc249373019@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc249315948@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc249315948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249373019
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/default.nix b/pkgs/desktops/gnome-3/misc/gnome-screensaver/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +      attrPath = "gnome3.${pname}";
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Component of Gnome Flashback that provides screen locking.";

Done.
