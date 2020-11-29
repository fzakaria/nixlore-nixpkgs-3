From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minigalaxy: init at 0.9.4
Date: Sun, 29 Nov 2020 03:14:40 +0000
Message-ID: <85658.rc532147987@nixpkgs.nixlore.dev>
In-Reply-To: <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
References: <85658@nixpkgs.nixlore.dev> <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85658#discussion_r532147987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://sharkwouter.github.io/minigalaxy/";
> +    downloadPage = "https://github.com/sharkwouter/minigalaxy/releases";
> +    description = "A simple GOG client for Linux";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.linux;
> +  };
> +}

Add missing final newline.
