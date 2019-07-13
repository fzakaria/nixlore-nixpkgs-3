From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-qt5: 1.2.1 -> 1.2.3
Date: Sat, 13 Jul 2019 09:03:06 +0000
Message-ID: <64674.rc303197911@nixpkgs.nixlore.dev>
In-Reply-To: <64674.patch.a354cbb7156b@nixpkgs.nixlore.dev>
References: <64674@nixpkgs.nixlore.dev> <64674.patch.a354cbb7156b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64674#discussion_r303197911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix b/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix
> @@ -32,11 +23,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage    = https://github.com/fcitx/fcitx-qt5;
> +    homepage    = "https://gitlab.com/fcitx/fcitx-qt5";

Not needed
