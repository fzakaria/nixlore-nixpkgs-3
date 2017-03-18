From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Define XCURSOR_PATH environment variable.
Date: Sat, 18 Mar 2017 17:50:23 +0000
Message-ID: <24005.rc106786713@nixpkgs.nixlore.dev>
In-Reply-To: <24005.patch.f80eeb5d854c@nixpkgs.nixlore.dev>
References: <24005@nixpkgs.nixlore.dev> <24005.patch.f80eeb5d854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24005#discussion_r106786713
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -42,6 +43,7 @@ in
>          GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];
>          XDG_CONFIG_DIRS = [ "/etc/xdg" ];
>          XDG_DATA_DIRS = [ "/share" ];
> +        XCURSOR_PATH = [ "/share/icons" ];
>          MOZ_PLUGIN_PATH = [ "/lib/mozilla/plugins" ];

Then again, I guess we stick all sorts of random mozilla and KDE stuff in here too... so perhaps this isn't the place to draw the line 😦
