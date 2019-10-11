From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update elm nodepackages
Date: Fri, 11 Oct 2019 11:31:10 +0000
Message-ID: <70962.rc333946924@nixpkgs.nixlore.dev>
In-Reply-To: <70962.rc333943649@nixpkgs.nixlore.dev>
References: <70962@nixpkgs.nixlore.dev> <70962.rc333943649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70962#discussion_r333946924
X-GitHub-Login: BrianHicks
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

from the commit message:

> I'm trying to upgrade a single Elm package version and can't without
> doing all of them. This pins the sources in NPM. Not perfect, but a
> start.

Is there a better way? I couldn't figure out which upgrades to npm deps were necessary for which upgrade and this is the only way I could figure out to separate them.
