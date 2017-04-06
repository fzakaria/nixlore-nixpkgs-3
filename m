From: "tosmi" <tosmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davmail: 4.7.2 -> 4.8.0
Date: Thu, 06 Apr 2017 19:42:01 +0000
Message-ID: <24668.rc110250381@nixpkgs.nixlore.dev>
In-Reply-To: <24668.patch.20fea7f44919@nixpkgs.nixlore.dev>
References: <24668@nixpkgs.nixlore.dev> <24668.patch.20fea7f44919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24668#discussion_r110250381
X-GitHub-Login: tosmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "davmail-4.7.2";
> +  name = "davmail-4.8.0";
>    src = fetchurl {
> -    url = "mirror://sourceforge/davmail/4.7.1/davmail-linux-x86_64-4.7.1-2416.tgz";
> -    sha256 = "196jr44kksb197biz984z664llf9z3d8rlnjm2iqcmgkjhx1mgy3";
> +    url = "mirror://sourceforge/davmail/4.7.1/davmail-linux-x86_64-4.8.0-2479.tgz";

oops, the mirror url seems to be wrong, still points to 4.7.1. building works never the less as i'm running 4.8.0. i will change the url, re-test and rebase my commits.
