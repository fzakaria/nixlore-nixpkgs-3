From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18_1_5 -> 18.2.4
Date: Mon, 28 Jan 2019 14:03:56 +0000
Message-ID: <54177.rc251426390@nixpkgs.nixlore.dev>
In-Reply-To: <54177.rc251214553@nixpkgs.nixlore.dev>
References: <54177@nixpkgs.nixlore.dev> <54177.rc251214553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54177#discussion_r251426390
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -7,11 +7,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "smartgithg-${version}";
> -  version = "18_1_5";
> +  version = "18_2_4";

Ah I didn't notice it was used in the url, but yeah I prefer it the way it's now, there's a bunch of other packages doing this too.
