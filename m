From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/wezterm: init
Date: Tue, 15 Dec 2026 16:42:04 +0000
Message-ID: <599780.rc4933088870@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4932427360@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4932427360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4933088870
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215164204.S8-3V-VFq4oDn-rrFLj8XUcRtsxvClrKKJmQgC2tuOw@z>

> diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
> @@ -0,0 +1,110 @@
> [...]
> +      description = description;
> +      type = lib.types.str;
> +    };
> +
> +  settings = cfg.settings // {
> +    enable_scroll_bar = cfg.scrollBar.enable;
> +    min_scroll_bar_height = cfg.scrollBar.minHeight;
> +    color_scheme = cfg.colorSchme;

done
