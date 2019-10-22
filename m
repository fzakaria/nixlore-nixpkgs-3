From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.{elm-test,elm-analyse}: elm 0.19.1 updates
Date: Tue, 22 Oct 2019 17:12:54 +0000
Message-ID: <71693.rc337643399@nixpkgs.nixlore.dev>
In-Reply-To: <71693.patch.ff88fe03d756@nixpkgs.nixlore.dev>
References: <71693@nixpkgs.nixlore.dev> <71693.patch.ff88fe03d756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71693#discussion_r337643399
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -3,7 +3,7 @@
>      "elm-verify-examples",
>      "elm-doc-preview",
>      "elm-upgrade",
> -    { "elm-analyse": "0.16.3" },
> +    "elm-analyse",

unblocked by update of nodePackages which which we share node-env.nix I believe
