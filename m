From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 09:25:07 +0000
Message-ID: <86459.rc418935878@nixpkgs.nixlore.dev>
In-Reply-To: <86459.rc418934407@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev> <86459.rc418934407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#discussion_r418935878
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -25,33 +26,97 @@ let
> [...]
> +    "ShareTechMono" = "share-tech-mono";
> +    "SourceCodePro" = "source-code-pro";
> +    "SpaceMono" = "space-mono";
> +    "Terminus" = "terminus";
> +    "Tinos" = "tinos";
> +    "Ubuntu" = "ubuntu";
> +    "UbuntuMono" = "ubuntu-mono";
> +    "VictorMono" = "victor-mono";

Correction: ~~#84858~~ -> https://github.com/NixOS/nixpkgs/pull/84979
