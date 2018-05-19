From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:36:58 +0000
Message-ID: <40752.rc189432397@nixpkgs.nixlore.dev>
In-Reply-To: <40752.patch.a5b47bb38673@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev> <40752.patch.a5b47bb38673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#discussion_r189432397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -50,18 +50,18 @@ let
>    ];
>  in buildRustPackage rec {
>    name = "alacritty-unstable-${version}";
> -  version = "2018-04-16";
> +  version = "2018-05-09";

I took this as an opportunity to update the package.
