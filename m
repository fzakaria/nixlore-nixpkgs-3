From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] octoprint: 1.3.10 -> 1.3.11
Date: Sat, 01 Jun 2019 07:21:26 +0000
Message-ID: <62321.rc289595923@nixpkgs.nixlore.dev>
In-Reply-To: <62321.patch.19096592022c@nixpkgs.nixlore.dev>
References: <62321@nixpkgs.nixlore.dev> <62321.patch.19096592022c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62321#discussion_r289595923
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -104,6 +104,25 @@ let
>        };
>      };
>  
> +    curaenginelegacy = buildPlugin rec {

Hm, if it's named `legacy` I guess they finally implemented a plugin for new `curaengine` too.
