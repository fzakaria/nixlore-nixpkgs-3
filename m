From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Mon, 23 Nov 2020 09:30:35 +0000
Message-ID: <72217.rc528567139@nixpkgs.nixlore.dev>
In-Reply-To: <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev> <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#discussion_r528567139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +                "${desktop-file-utils}/bin/update-desktop-database" \
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Gnome Twitch: enjoy Twitch on your GNU/Linux desktop";
> +    homepage = "https://gnome-twitch.vinszent.com";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [];

Please add yourself as a maintainer.
