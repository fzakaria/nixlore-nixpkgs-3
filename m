From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: init at 4.2.0
Date: Sun, 10 Mar 2019 23:00:19 +0000
Message-ID: <57246.rc264063790@nixpkgs.nixlore.dev>
In-Reply-To: <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
References: <57246@nixpkgs.nixlore.dev> <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57246#discussion_r264063790
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ninja
> +    pantheon.vala
> +    pkgconfig
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    desktop-file-utils

This is probably a `nativeBuildInputs`.
