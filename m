From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Fri, 19 May 2017 10:06:43 +0000
Message-ID: <25744.rc117447855@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.b4c42cc95549@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.b4c42cc95549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r117447855
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -58,6 +58,7 @@
>  , "smartdc"
>  , "stylus"
>  , "svgo"
> +, { "taiga-events": "https://github.com/betaboon/taiga-events/tarball/4a0b0b1a21d224982b45c0fd84e4353f64ac95a8" }

this can go back to mainline as soon as https://github.com/taigaio/taiga-events/pull/30/files is merged
