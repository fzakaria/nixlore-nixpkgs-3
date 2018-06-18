From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 18 Jun 2018 21:54:31 +0000
Message-ID: <42060.rc196237838@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc195731285@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc195731285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r196237838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -95,6 +95,8 @@ rec {
>  
>      wasm32   = { bits = 32; significantByte = littleEndian; family = "wasm"; };
>      wasm64   = { bits = 64; significantByte = littleEndian; family = "wasm"; };
> +
> +    avr      = { bits = 32; significantByte = littleEndian; family = "avr"; };

The family is optional, it can be skipped.
