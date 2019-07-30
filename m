From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Tue, 30 Jul 2019 20:57:45 +0000
Message-ID: <65291.rc308939354@nixpkgs.nixlore.dev>
In-Reply-To: <65291.rc308822019@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.rc308822019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r308939354
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -32,5 +32,13 @@ in {
>        "$HOME/.local/share/flatpak/exports"
>        "/var/lib/flatpak/exports"
>      ];
> +
> +    users.users.flatpak = {

Yep, will add a comment about SELinux.
