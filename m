From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Tue, 24 Dec 2019 06:55:28 +0000
Message-ID: <75922.rc361082710@nixpkgs.nixlore.dev>
In-Reply-To: <75922.rc359761361@nixpkgs.nixlore.dev>
References: <75922@nixpkgs.nixlore.dev> <75922.rc359761361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922#discussion_r361082710
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -41,26 +52,69 @@ in {
> [...]
> +        };
> +
> +        wantedBy = [ "default.target" ];
> +      };
> +    })
> +  ]);
>  }
> +

:heavy_check_mark:
