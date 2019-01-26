From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18_1_5 -> 18.2.4
Date: Sat, 26 Jan 2019 22:13:24 +0000
Message-ID: <54177.rc251214553@nixpkgs.nixlore.dev>
In-Reply-To: <54177.patch.e036a3d61635@nixpkgs.nixlore.dev>
References: <54177@nixpkgs.nixlore.dev> <54177.patch.e036a3d61635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54177#discussion_r251214553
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

Can you do `s/_/\./g`?
