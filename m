From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.15.4 -> 2.16.1
Date: Tue, 24 Mar 2020 13:55:46 +0000
Message-ID: <82876.rc397170583@nixpkgs.nixlore.dev>
In-Reply-To: <82876.patch.fbc01ec1bb37@nixpkgs.nixlore.dev>
References: <82876@nixpkgs.nixlore.dev> <82876.patch.fbc01ec1bb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82876#discussion_r397170583
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -2,11 +2,11 @@
>  
>  mkDerivation rec {
>    pname = "gede";
> -  version = "2.15.4";
> +  version = "2.16.1";

version = "2.16.2";
