From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 12:54:29 +0000
Message-ID: <75034.rc420085419@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420085419
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
> @@ -1,26 +1,36 @@
> [...]
>      description = "FiraCode unicode ligature glyphs in private use area";
>      longDescription = ''
>        FiraCode uses ligatures, which some editors don’t support.
>        This addition adds them as glyphs to the private unicode use area.
>        See https://github.com/tonsky/FiraCode/issues/211.
> +
> +      Use https://gist.github.com/xieve/d5a01cc59896c3973cb16df9ba8d30d4 script
> +      to patch fira code with current version.

I'm not sure this needs to be in the description. I would rather have this information up in the source near where the script is actually called.
