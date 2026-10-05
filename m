From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Mon, 05 Oct 2026 18:32:30 +0000
Message-ID: <569651.rc4187417295@nixpkgs.nixlore.dev>
In-Reply-To: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4187417295
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005183230.a7-_ko4kgdgA1FONAc8ZPSeKnHcENfe3Jz3klx6Hass@z>

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1933,12 +1933,12 @@
>    ./services/x11/display-managers/xpra.nix
>    ./services/x11/extra-layouts.nix
>    ./services/x11/fractalart.nix
> +  ./services/x11/gammastep.nix

forgot to change the path here (note the CI failures)
