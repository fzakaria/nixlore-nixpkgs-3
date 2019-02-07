From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: make reproducible
Date: Thu, 07 Feb 2019 23:26:30 +0000
Message-ID: <55421.rc254907709@nixpkgs.nixlore.dev>
In-Reply-To: <55421.rc254906475@nixpkgs.nixlore.dev>
References: <55421@nixpkgs.nixlore.dev> <55421.rc254906475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55421#discussion_r254907709
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -13,6 +13,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1q0nld3g0d210zmdjyjzjz2xb2bw1s58gj6zsx7p8q30yh0wg610";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Hmm, I was thinking the name of the patch was sufficient, plus the contents of the patch itself -- but happy to add a comment :)
