From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-awesome_4: Readd, font-awesome_5: 5.9.0 -> 5.10.0
Date: Tue, 23 Jul 2019 05:52:36 +0000
Message-ID: <65240.rc306138193@nixpkgs.nixlore.dev>
In-Reply-To: <65240@nixpkgs.nixlore.dev>
References: <65240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65240#discussion_r306138193
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/font-awesome-4/default.nix b/pkgs/data/fonts/font-awesome-4/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchzip }:
> +let
> +  version = "4.7.0";
> +in fetchzip rec {
> +  name = "font-awesome-${version}";

Can you add a concrete example, why we have this package? Then we can reevaluate in future if we still need the old version.
