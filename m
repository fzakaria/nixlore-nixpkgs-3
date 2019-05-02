From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Thu, 02 May 2019 17:45:02 +0000
Message-ID: <60775.rc280527324@nixpkgs.nixlore.dev>
In-Reply-To: <60775.rc280498247@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev> <60775.rc280498247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#discussion_r280527324
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shub/default.nix b/pkgs/development/python-modules/shub/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      tqdm
> +      six
> +    ];
> +    
> +    # Tests are network-based
> +    doCheck = false;
> +    
> +    # Prevent unicode decoding error in setup.py

To be honest, I don't see it anymore either :/
