From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.{elm-test,elm-analyse}: elm 0.19.1 updates
Date: Tue, 22 Oct 2019 17:13:14 +0000
Message-ID: <71693.rc337643619@nixpkgs.nixlore.dev>
In-Reply-To: <71693.patch.ff88fe03d756@nixpkgs.nixlore.dev>
References: <71693@nixpkgs.nixlore.dev> <71693.patch.ff88fe03d756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71693#discussion_r337643619
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
> @@ -5015,349 +5141,148 @@ in
>    elm-test = nodeEnv.buildNodePackage {
>      name = "elm-test";
>      packageName = "elm-test";
> -    version = "0.19.0-rev6";
> +    version = "0.19.1";

this is the most important update.
