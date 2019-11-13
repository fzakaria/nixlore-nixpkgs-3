From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xits-math: fonttools requires python3
Date: Wed, 13 Nov 2019 11:50:26 +0000
Message-ID: <73329.rc345716630@nixpkgs.nixlore.dev>
In-Reply-To: <73329.patch.96326828f420@nixpkgs.nixlore.dev>
References: <73329@nixpkgs.nixlore.dev> <73329.patch.96326828f420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73329#discussion_r345716630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/xits-math/default.nix b/pkgs/data/fonts/xits-math/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = https://github.com/khaledhosny/xits-math;
> +    homepage = "https://github.com/alif-type/xits";

adding quotes is an unnecessary change
