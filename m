From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/wezterm: init
Date: Thu, 17 Dec 2026 14:13:48 +0000
Message-ID: <599780.rc4963483860@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4958977959@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4958977959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4963483860
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217141348.xwTV0TxFhpPOl2oheH47FRM9wNXRVp38WkcQ_oIO1P4@z>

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

done
