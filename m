From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 13:46:40 +0000
Message-ID: <62608.rc290303798@nixpkgs.nixlore.dev>
In-Reply-To: <62608.patch.67f340ec00c8@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.patch.67f340ec00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290303798
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -6,15 +6,15 @@
>  
>  let
>    pname = "wlroots";
> -  version = "0.5.0";
> +  version = "0.6.0";

I realise you didn't write this but is there any reason pname and version can't go inside the derivation and the `name = "${pname}-${version}";` line removed
