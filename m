From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kdepim 17.08
Date: Thu, 24 Aug 2017 13:17:51 +0000
Message-ID: <28418.rc135011452@nixpkgs.nixlore.dev>
In-Reply-To: <28418.patch.1c0179e84da8@nixpkgs.nixlore.dev>
References: <28418@nixpkgs.nixlore.dev> <28418.patch.1c0179e84da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28418#discussion_r135011452
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/k3b.nix b/pkgs/applications/kde/k3b.nix
> @@ -15,7 +15,7 @@ mkDerivation {
>      maintainers = with maintainers; [ sander phreedom ];
>      platforms = platforms.linux;
>    };
> -  nativeBuildInputs = [ extra-cmake-modules kdoctools makeWrapper shared_mime_info ];

Why is `shared_mime_info` removed from `nativeBuildInputs` but retained in the arguments to the package (above)?
