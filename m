From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 11:20:32 +0000
Message-ID: <525356.rc3871216378@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3871216378
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260827112032.IfISf8-gAvuEXq8Sb9BVI5dpKPR9QqxTAK8GKsoLxWk@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +        ]
> +      }
> +  '';
> +
> +  pythonImportsCheck = [ "autorecon" ];
> +
> +  meta = {
> +    description = "AutoRecon is a multi-threaded network reconnaissance tool which performs automated enumeration of services. ";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "multi-threaded network reconnaissance tool which performs automated enumeration of services";
```
