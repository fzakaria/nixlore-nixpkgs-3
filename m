From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Sat, 09 May 2020 20:40:52 +0000
Message-ID: <86495.rc422543576@nixpkgs.nixlore.dev>
In-Reply-To: <86495.rc422528004@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.rc422528004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r422543576
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    libXi
> +    libnotify
> +    openssl
> +    xdotool
> +  ];
> +
> +  cargoBuildFlags = [ "--locked" ];
> +

I thus removed the extra line.
