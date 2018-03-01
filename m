From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Thu, 01 Mar 2018 20:29:55 +0000
Message-ID: <36187.rc171684636@nixpkgs.nixlore.dev>
In-Reply-To: <36187.patch.34487947ce66@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.patch.34487947ce66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r171684636
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -130,6 +130,18 @@ in
>        '';
>      };
>  
> +    crossSystem = mkOption {
> +      type = types.nullOr types.attrs;

Don't let me forget about this when I return to https://github.com/NixOS/nixpkgs/pull/34444
