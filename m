From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/wezterm: init
Date: Thu, 17 Dec 2026 08:00:35 +0000
Message-ID: <599780.rc4958977959@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.0cded3832e79@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.0cded3832e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4958977959
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217080035.1gbwMQptiM4Y21KhJsJXSipj5595R1Z6Bl3FKijlwws@z>

> diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        colorScheme = mkStringOption "the used color_scheme" "FunForrest";
> +
> +        enable = lib.mkEnableOption "wezterm, a GPU-accelerated cross-platform terminal emulator";
> +
> +        package = lib.mkPackageOption pkgs "wezterm" { };
> +
> +        fontSize = mkIntOption 10 "wetzterms font_size";

typo: `wetzterms` should be `wezterm`
