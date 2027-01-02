From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:30:24 +0000
Message-ID: <553364.rc5119738755@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584625027@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584625027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119738755
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003024.2vEMDyQu5cpRKtJ6Lav0zsdB2d9Nf7uBL42StKu2nZg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +        }
> +      else
> +        base;
> +
> +  typeToSchema = typeToSchema' [ ];
> +
> +  /**
> +    Generate documentation template as a JSON Schema compatible attribute set preserving module option structure.

See https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119738650
