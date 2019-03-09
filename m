From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pb_cli: 1.0 -> 2019-03-10
Date: Sat, 09 Mar 2019 23:16:21 +0000
Message-ID: <57167.rc264017965@nixpkgs.nixlore.dev>
In-Reply-To: <57167.rc264017834@nixpkgs.nixlore.dev>
References: <57167@nixpkgs.nixlore.dev> <57167.rc264017834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57167#discussion_r264017965
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pb_cli/default.nix b/pkgs/tools/misc/pb_cli/default.nix
> @@ -7,17 +7,15 @@ assert clipboard -> xclip != null;
>  
>  stdenv.mkDerivation rec {
>    name = "pb_cli-${version}";
> -  version = "1.0";
> +  version = "2.0";

thanks, fixed
