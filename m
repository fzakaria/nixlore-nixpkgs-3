From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.4.0
Date: Mon, 04 May 2020 11:14:19 +0000
Message-ID: <86569.rc419363439@nixpkgs.nixlore.dev>
In-Reply-To: <86569.patch.d1b8e5652ab2@nixpkgs.nixlore.dev>
References: <86569@nixpkgs.nixlore.dev> <86569.patch.d1b8e5652ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86569#discussion_r419363439
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "3D wayland compositor";
> +    homepage = "https://wayfire.org/";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Thra11 wucke13 ];

Realistically speaking, I'm probably not go to maintain these packages in any meaningful way.
