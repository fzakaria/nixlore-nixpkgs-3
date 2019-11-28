From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 15:35:22 +0000
Message-ID: <74332.rc351842691@nixpkgs.nixlore.dev>
In-Reply-To: <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351842691
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/default.nix b/pkgs/applications/graphics/akira/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ${desktop-file-utils.out}/bin/update-desktop-database $out/share/applications
> +  '';
> +
> +  meta = with lib; {
> +    description = "Native Linux Design application built in Vala and GTK";
> +    homepage = "https://github.com/akiraux/Akira";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ filalex77 ];

This app is a elementary application :sparkles: Can you add `pantheon.maintainers`. (it's currently just me).
