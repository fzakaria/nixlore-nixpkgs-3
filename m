From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Sun, 09 Jun 2019 18:25:55 +0000
Message-ID: <62899.rc291845343@nixpkgs.nixlore.dev>
In-Reply-To: <62899@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r291845343
X-GitHub-Login: turboMaCk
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

should be probably removed but I feel regenerating all node10 deps is out of scope of this PR.
