From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: handle mips family properly
Date: Sun, 03 Nov 2019 20:17:31 +0000
Message-ID: <72727.rc341870209@nixpkgs.nixlore.dev>
In-Reply-To: <72727.rc341860140@nixpkgs.nixlore.dev>
References: <72727@nixpkgs.nixlore.dev> <72727.rc341860140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72727#discussion_r341870209
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -327,6 +327,7 @@ rec {
>          }
>        ];
>      };
> +    gnuabi64     = { abi = "64"; };

What is the `abi = "64"` for?
