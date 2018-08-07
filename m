From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 17:34:22 +0000
Message-ID: <44556.rc208319797@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208011113@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208011113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208319797
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -0,0 +1,163 @@
> [...]
> +              L = "San Francisco";
> +              O = "Example, LLC";
> +              ST = "CA";
> +            }
> +          ];
> +        };
> +        service = "nginx";
> +      };

Done. https://github.com/NixOS/nixpkgs/pull/44556/commits/e77155cbf3eafde44bc923e6f19b0e974a86c8f2
