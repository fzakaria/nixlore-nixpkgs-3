From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.cord-nvim: 2.2.7 -> 2.3.29
Date: Sun, 20 Dec 2026 15:56:25 +0000
Message-ID: <605085.rc4993769042@nixpkgs.nixlore.dev>
In-Reply-To: <605085.patch.93830595e314@nixpkgs.nixlore.dev>
References: <605085@nixpkgs.nixlore.dev> <605085.patch.93830595e314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605085#discussion_r4993769042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220155625.K_7nkkVkGJRH2fRlVXdGmzgOTULNT03_DOd8CM344cc@z>

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
> @@ -62,10 +62,18 @@ vimUtils.buildVimPlugin {
> [...]
>      license = lib.licenses.asl20;
>      changelog = "https://github.com/vyfor/cord.nvim/releases/tag/v${version}";
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      qacow37
> +    ];
>    };

Please, move this to a dedicated commit: `vimPlugins.cord-nvim: add qacow37 to maintainers`
