From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emojione: add fontconfig module
Date: Wed, 15 Nov 2017 14:43:04 +0000
Message-ID: <30936.rc151144513@nixpkgs.nixlore.dev>
In-Reply-To: <30936.patch.1d7d865e4a10@nixpkgs.nixlore.dev>
References: <30936@nixpkgs.nixlore.dev> <30936.patch.1d7d865e4a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30936#discussion_r151144513
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig-emojione.nix b/nixos/modules/config/fonts/fontconfig-emojione.nix
> @@ -0,0 +1,56 @@
> [...]
> +      fontconfig = {
> +
> +        emojione = {
> +          enable = mkOption {
> +            type = types.bool;
> +            default = false;
> +            description = ''
> +              Enable emojione settings.

Could we change this to something more descriptive, such as `Display all emoji with the emojione font.`?
