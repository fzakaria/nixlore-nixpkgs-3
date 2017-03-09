From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Thu, 09 Mar 2017 13:11:16 +0000
Message-ID: <23660.rc105158861@nixpkgs.nixlore.dev>
In-Reply-To: <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r105158861
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,292 @@
> [...]
> +        '';
> +      };
> +
> +      lastfm = {
> +        enable = mkOption {
> +          default = false;
> +          type = types.bool;
> +          description = "

Better use '' (two single quotes for multiline string).
But this is only one line so you can reduce two "...." in one line.
