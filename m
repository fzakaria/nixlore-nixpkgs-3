From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Wed, 15 Jan 2020 01:17:16 +0000
Message-ID: <76180.rc366654983@nixpkgs.nixlore.dev>
In-Reply-To: <76180.patch.296ae3300dc6@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.patch.296ae3300dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r366654983
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25798,6 +25798,8 @@ in
>  
>    sentencepiece = callPackage ../development/libraries/sentencepiece {};
>  
> +  xp-pen-g430 = callPackage ../misc/drivers/xp-pen-g430 {};

Should use `libsForQt5.callPackage`
https://nixos.org/nixpkgs/manual/#sec-language-qt
