From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Mon, 10 Jun 2019 08:12:31 +0000
Message-ID: <62899.rc291917245@nixpkgs.nixlore.dev>
In-Reply-To: <62899.rc291845343@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev> <62899.rc291845343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r291917245
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -21,10 +21,10 @@
> [...]
>  , "dnschain"
>  , "elasticdump"
> -, "elm-doc-preview"
> +// , "elm-doc-preview" - surpassed by elmPackages.elm-doc-preview https://github.com/NixOS/nixpkgs/pull/62899
>  , "elm-live"
>  , "elm-oracle"
> -, "elm-test"
> +// , "elm-test" - surpassed by elmPackages.elm-doc-preview https://github.com/NixOS/nixpkgs/pull/62899

JSON doesn't support comments so you can just remove them and next time someone regenerates it will be gone.
