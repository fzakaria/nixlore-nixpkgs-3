From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:35:22 +0000
Message-ID: <48637.rc248529696@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248529696
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/elementary-gsettings-schemas/default.nix b/pkgs/desktops/elementary/desktop/elementary-gsettings-schemas/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    plank
> +  ] ++ extraGSettingsOverridePackages;
> +
> +in
> +
> +with stdenv.lib;
> +
> +runCommand "elementary-gsettings-desktop-schemas" {}

It would probably be nice in the future if we didn't have to duplicate this everywhere as well.
