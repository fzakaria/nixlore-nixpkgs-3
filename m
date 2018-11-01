From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/system: More Types of CPUs Added
Date: Thu, 01 Nov 2018 19:13:07 +0000
Message-ID: <49588.rc230163378@nixpkgs.nixlore.dev>
In-Reply-To: <49588.patch.0607adde1a5d@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev> <49588.patch.0607adde1a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588#discussion_r230163378
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -101,6 +103,8 @@ rec {
>  
>      wasm32   = { bits = 32; significantByte = littleEndian; family = "wasm"; };
>      wasm64   = { bits = 64; significantByte = littleEndian; family = "wasm"; };
> +    
> +    alpha    = { bits = 64; significantBye = littleEndian; family = "alpha"; };

typo: `significantByte` to fix eval
