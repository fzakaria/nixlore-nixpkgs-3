From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update wine{unstable,staging,mono,winetricks}
Date: Wed, 03 Apr 2019 01:50:02 +0000
Message-ID: <58506.rc271554730@nixpkgs.nixlore.dev>
In-Reply-To: <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
References: <58506@nixpkgs.nixlore.dev> <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58506#discussion_r271554730
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -31,33 +31,33 @@ in rec {
> [...]
> +      sha256 = "0y47mfjkb2viraqrvi8qpjn2935sra81h3l4bvaag737s7zmj0c9";
>      };
>    };
>  
>    unstable = fetchurl rec {
>      # NOTE: Don't forget to change the SHA256 for staging as well.
> -    version = "4.2";
> +    version = "4.4";

```suggestion
    version = "4.5";
```
