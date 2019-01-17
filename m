From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 01:42:36 +0000
Message-ID: <48637.rc248514529@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248514529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/switchboard-plugs/pantheon-shell/default.nix b/pkgs/desktops/elementary/apps/switchboard-plugs/pantheon-shell/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gnome-desktop
> +    elementary-settings-daemon
> +    granite
> +    gtk3
> +    libgee
> +    plank
> +    switchboard
> +  ];

Seems to depend on `gnome3.gsettings-desktop-schemas`:

https://github.com/elementary/switchboard-plug-pantheon-shell/blob/3686df04b9245c50540a4a794bf2f35b7447f651/src/Views/Wallpaper.vala#L68
