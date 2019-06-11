From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Tue, 11 Jun 2019 10:33:43 +0000
Message-ID: <62899.rc292387789@nixpkgs.nixlore.dev>
In-Reply-To: <62899.rc291845367@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev> <62899.rc291845367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r292387789
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/patches/elmi-to-json.patch b/pkgs/development/compilers/elm/packages/patches/elmi-to-json.patch
> @@ -0,0 +1,31 @@
> [...]
> ++  - directory
> ++  - filepath
> ++  - optparse-applicative
> ++  - safe-exceptions
> ++  - text
> +   ghc-options:
> +   - -Wall
> +   - -Werror

this was merged in upstream so I think we now ca avoid both `doJailbreak` and patch. https://github.com/stoeffel/elmi-to-json/pull/28
