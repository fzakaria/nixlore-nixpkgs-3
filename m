From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/system: More Types of CPUs Added
Date: Thu, 01 Nov 2018 14:10:11 +0000
Message-ID: <49588.rc230053760@nixpkgs.nixlore.dev>
In-Reply-To: <49588.patch.0607adde1a5d@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev> <49588.patch.0607adde1a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588#discussion_r230053760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -80,6 +80,7 @@ rec {
>      armv8r   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "8"; };
>      armv8m   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "8"; };
>      aarch64  = { bits = 64; significantByte = littleEndian; family = "arm"; version = "8"; };
> +    aarch64_be = { bits = 64; significantByte = bigEndian; family = "arm" version = "8"; };

```suggestion
    aarch64_be = { bits = 64; significantByte = bigEndian; family = "arm"; version = "8"; };
```
