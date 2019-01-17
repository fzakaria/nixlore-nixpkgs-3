From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 08:08:26 +0000
Message-ID: <48637.rc248570570@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248514529@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248514529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248570570
X-GitHub-Login: worldofpeace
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

Ugh, the schema glory https://github.com/elementary/switchboard-plug-pantheon-shell/blame/91b5b9b2f2ae614c1c2e88490e9c67d431431777/src/Views/Appearance.vala#L25

I could add these to `switchboard`.
