From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update and add some Octoprint plugins
Date: Fri, 14 Feb 2020 20:53:29 +0000
Message-ID: <80057.rc379639702@nixpkgs.nixlore.dev>
In-Reply-To: <80057.rc379546007@nixpkgs.nixlore.dev>
References: <80057@nixpkgs.nixlore.dev> <80057.rc379546007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80057#discussion_r379639702
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -168,13 +168,13 @@ let
>  
>      printtimegenius = buildPlugin rec {
>        pname = "PrintTimeGenius";
> -      version = "2.0.2";
> +      version = "2.2.1";

Oh ok, thanks for the heads up.
