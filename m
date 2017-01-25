From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Wed, 25 Jan 2017 07:39:14 +0000
Message-ID: <22101.rc97723223@nixpkgs.nixlore.dev>
In-Reply-To: <22101.patch.c0d60b9dbee0@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev> <22101.patch.c0d60b9dbee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#discussion_r97723223
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -40,22 +40,6 @@ let
>      '';
>    };
>  
> -  mkDictFromRedIRIS =

for future references: https://github.com/LibreOffice/dictionaries
