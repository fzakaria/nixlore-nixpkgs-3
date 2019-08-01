From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_12: 0.12.5 -> 0.12.6
Date: Thu, 01 Aug 2019 16:46:18 +0000
Message-ID: <65729.rc309795287@nixpkgs.nixlore.dev>
In-Reply-To: <65729.patch.97cadbd9b903@nixpkgs.nixlore.dev>
References: <65729@nixpkgs.nixlore.dev> <65729.patch.97cadbd9b903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65729#discussion_r309795287
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -89,16 +89,16 @@ let
>  in rec {
>    terraform_0_11 = pluggable (generic {
>      version = "0.11.14";
> -    sha256 = "1bzz5wy13gh8j47mxxp6ij6yh20xmxd9n5lidaln3mf1bil19dmc";
> +    sha256 = "";

please revert this change.
