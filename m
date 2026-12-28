From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 28 Dec 2026 09:19:28 +0000
Message-ID: <432632.rc5072245815@nixpkgs.nixlore.dev>
In-Reply-To: <432632.rc5063063711@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.rc5063063711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5072245815
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -86,15 +101,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +          "--control_file",
> +          "{connection_file}"
> +        ],
> +        "display_name": "Rust",
> +        "language": "rust",
> +        "interrupt_mode": "message"
> +      }
> +      EOF

done
