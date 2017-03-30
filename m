From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: init at 0.5.98
Date: Thu, 30 Mar 2017 22:14:10 +0000
Message-ID: <24483.rc109050535@nixpkgs.nixlore.dev>
In-Reply-To: <24483.patch.09e4ece6e18d@nixpkgs.nixlore.dev>
References: <24483@nixpkgs.nixlore.dev> <24483.patch.09e4ece6e18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24483#discussion_r109050535
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Dock-style app launcher based on Plasma frameworks";
> +    homepage = https://github.com/psifidotos/Latte-Dock;
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ benley ];

maintainers = [ maintainers.benley ];
