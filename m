From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sun, 21 Oct 2018 15:43:39 +0000
Message-ID: <48289.rc226867428@nixpkgs.nixlore.dev>
In-Reply-To: <48289.patch.1864f6b30031@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.patch.1864f6b30031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r226867428
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,57 @@
> [...]
> +            refresh_delay = 72;
> +          };
> +        }
> +      '';
> +      type = types.attrs;
> +    };
> +
> +    package = mkOption {

What is the rationale for making this configurable?
