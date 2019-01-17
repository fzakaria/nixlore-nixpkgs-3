From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 20:52:18 +0000
Message-ID: <48637.rc248836075@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248514529@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248514529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248836075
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

You mean by patching the source hardcoding the gsettings?
