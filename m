From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Thu, 13 Jun 2019 14:43:57 +0000
Message-ID: <62899.rc293417380@nixpkgs.nixlore.dev>
In-Reply-To: <62899@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r293417380
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -0,0 +1,7 @@
> +[
> +    "elm-test",
> +    "elm-verify-examples",
> +    "elm-doc-preview",
> +    { "elm-analyse": "0.16.3" },

possible fix for 0.16.4 https://github.com/stil4m/elm-analyse/pull/208
