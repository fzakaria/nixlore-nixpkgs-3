From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: update to latest versions
Date: Fri, 03 Jan 2020 09:59:56 +0000
Message-ID: <76866.rc362755555@nixpkgs.nixlore.dev>
In-Reply-To: <76866.patch.d14669c94c68@nixpkgs.nixlore.dev>
References: <76866@nixpkgs.nixlore.dev> <76866.patch.d14669c94c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76866#discussion_r362755555
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
> @@ -4790,57 +4889,49 @@ in
>    elm-test = nodeEnv.buildNodePackage {
>      name = "elm-test";
>      packageName = "elm-test";
> -    version = "0.19.1";
> +    version = "0.19.1-revision2";

elm-test update
