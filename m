From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update elm nodepackages
Date: Fri, 11 Oct 2019 15:38:26 +0000
Message-ID: <70962.rc334053833@nixpkgs.nixlore.dev>
In-Reply-To: <70962.rc333943649@nixpkgs.nixlore.dev>
References: <70962@nixpkgs.nixlore.dev> <70962.rc333943649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70962#discussion_r334053833
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -1,10 +1,10 @@
> [...]
> +    { "elm-upgrade": "0.19.6" },
>      { "elm-analyse": "0.16.3" },
> -    "elm-live",
> -    "elm-xref",
> -    "@elm-tooling/elm-language-server"
> +    { "elm-live": "4.0.1" },
> +    { "elm-xref": "4.0.0" },
> +    { "@elm-tooling/elm-language-server": "1.4.1" }

So I would remove those versions and do updates of everything as a part of this PR. We can rename this to `elmPackages.*:.....`. I will also try to build all the things myself locally to help with testing. Does it sound good @BrianHicks?
