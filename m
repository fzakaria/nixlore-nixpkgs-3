From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Wed, 04 Mar 2020 07:46:23 +0000
Message-ID: <80812.rc387494638@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc387342348@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc387342348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387494638
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -0,0 +1,177 @@
> [...]
> +, enableWispr ? true
> +, enableTools ? true
> +, enableStats ? true
> +, enableClient ? true
> +, enableDatafiles ? true
> +# optional features which are turned *off* by default
> +, enableNetworkManager ? false
> +, networkmanager ? null

:+1:.
