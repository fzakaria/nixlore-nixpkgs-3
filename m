From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 22:54:27 +0000
Message-ID: <80812.rc386148976@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc386140677@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc386140677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386148976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2464,6 +2464,36 @@ in
>    conspy = callPackage ../os-specific/linux/conspy {};
>  
>    connman = callPackage ../tools/networking/connman { };
> +  connmanThin = callPackage ../tools/networking/connman {

I'm not sure I understand the idea of this syntax.. Where should I put all of the `enableThis = true/false;` flags?
