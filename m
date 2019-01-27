From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.6.5 -> 3.6.6
Date: Sun, 27 Jan 2019 18:06:56 +0000
Message-ID: <54711.rc251248121@nixpkgs.nixlore.dev>
In-Reply-To: <54711.patch.4fe53f33a659@nixpkgs.nixlore.dev>
References: <54711@nixpkgs.nixlore.dev> <54711.patch.4fe53f33a659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54711#discussion_r251248121
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/3.6.nix b/pkgs/development/libraries/gnutls/3.6.nix
> @@ -1,11 +1,11 @@
> [...]
>  callPackage ./generic.nix (args // rec {
> -  version = "3.6.5";
> +  version = "3.6.6";
>  
>    src = fetchurl {
>      url = "mirror://gnupg/gnutls/v3.6/gnutls-${version}.tar.xz";
> -    sha256 = "0ddvg97dyrh8dkffv1mdc0knxx5my3qdbzv97s4a6jggmk9wwgh7"; # 3.6.5
> +    sha256 = "19rcfgsfxb01cyz8jxmmgkjqc7y5s97amajzyknk1i1amywcm6mv"; # 3.6.6

I left this comment here by accident, so we can drop it any time.  (I copied the line from my dev expressions where I'm keeping multiple versions.)
