From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Thu, 19 Dec 2019 09:27:57 +0000
Message-ID: <75922.rc359761361@nixpkgs.nixlore.dev>
In-Reply-To: <75922.patch.b4bacff13f02@nixpkgs.nixlore.dev>
References: <75922@nixpkgs.nixlore.dev> <75922.patch.b4bacff13f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922#discussion_r359761361
X-GitHub-Login: rvolosatovs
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

Remove newline
