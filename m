From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rootston: Use an attribute set and the new keyboard configuration format
Date: Fri, 06 Apr 2018 19:39:42 +0000
Message-ID: <38401.rc179856940@nixpkgs.nixlore.dev>
In-Reply-To: <38401.rc179038328@nixpkgs.nixlore.dev>
References: <38401@nixpkgs.nixlore.dev> <38401.rc179038328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38401#discussion_r179856940
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rootston.nix b/nixos/modules/programs/rootston.nix
> @@ -53,32 +49,50 @@ in {
> [...]
>        description = ''
>          Default configuration for rootston (used when called without any
>          parameters).
>        '';
>      };
>  
> +    extraConfig = mkOption {
> +      type = types.attrs;

@Profpatsch Thank you very much for your review and apologies that I had to close this PR.
