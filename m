From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the descriptions and examples
Date: Sun, 24 Dec 2017 06:43:52 +0000
Message-ID: <33015.rc158594854@nixpkgs.nixlore.dev>
In-Reply-To: <33015.rc158588721@nixpkgs.nixlore.dev>
References: <33015@nixpkgs.nixlore.dev> <33015.rc158588721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33015#discussion_r158594854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -70,4 +80,6 @@ in
>      fonts.enableDefaultFonts = mkDefault true;
>      programs.dconf.enable = mkDefault true;
>    };
> +
> +  meta.maintainers = with lib.maintainers; [ gnidorah primeos ];

@primeos Sure, thanks.
