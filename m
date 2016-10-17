From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bareos: add service module for bareos
Date: Mon, 17 Oct 2016 10:34:38 +0000
Message-ID: <19607.rc83617084@nixpkgs.nixlore.dev>
In-Reply-To: <19607.patch.1bd67c99a563@nixpkgs.nixlore.dev>
References: <19607@nixpkgs.nixlore.dev> <19607.patch.1bd67c99a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19607#discussion_r83617084
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bareos.nix b/nixos/modules/services/backup/bareos.nix
> @@ -0,0 +1,292 @@
> [...]
> +        keypair = mkOption {
> +          default = "";
> +          description = ''
> +            Path to PKI keypair file.
> +          '';
> +        };
> +
> +        key = mkOption {

type missing
