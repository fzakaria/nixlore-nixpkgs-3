From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] octoprint: 1.3.10 -> 1.3.11
Date: Sat, 01 Jun 2019 08:37:54 +0000
Message-ID: <62321.rc289597876@nixpkgs.nixlore.dev>
In-Reply-To: <62321.rc289595923@nixpkgs.nixlore.dev>
References: <62321@nixpkgs.nixlore.dev> <62321.rc289595923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62321#discussion_r289597876
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -104,6 +104,25 @@ let
>        };
>      };
>  
> +    curaenginelegacy = buildPlugin rec {

Unfortunately no, as far as I can tell.  They just decided to get rid of the ancient cura version.
