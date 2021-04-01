From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Thu, 01 Apr 2021 17:50:44 +0000
Message-ID: <80113.rc605840864@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r605840864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    description = "Extending and consolidating hosts files from several well-curated sources";
> +    # While the python script may be MIT
> +    # the various sources are under various licenses
> +    # not all host sources are under free licenses,let alone permissive one
> +    # https://github.com/StevenBlack/hosts#sources-of-hosts-data-unified-in-this-variant
> +    license = licenses.unfreeRedistributable;
> +    platforms = platforms.all;
> +    mantainers = [ mantainers.pasqui23 ];

```suggestion
    maintainers = [ mantainers.pasqui23 ];
```

This fixed eval.
