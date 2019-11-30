From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libappindicator-gtk2: add missing automake step
Date: Sat, 30 Nov 2019 16:40:24 +0000
Message-ID: <74733.rc352293326@nixpkgs.nixlore.dev>
In-Reply-To: <74733.rc352287835@nixpkgs.nixlore.dev>
References: <74733@nixpkgs.nixlore.dev> <74733.rc352287835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74733#discussion_r352293326
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''

Yes you are right, fixed in a new commit
