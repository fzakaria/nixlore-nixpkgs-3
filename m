From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-coverage: init at 0.0.3
Date: Tue, 17 Mar 2020 13:31:27 +0000
Message-ID: <82779.rc393680181@nixpkgs.nixlore.dev>
In-Reply-To: <82779.patch.baf37aabad31@nixpkgs.nixlore.dev>
References: <82779@nixpkgs.nixlore.dev> <82779.patch.baf37aabad31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82779#discussion_r393680181
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -1,10 +1,11 @@
> [...]
> +    "@elm-tooling/elm-language-server",
>      "elm-live",
> -    "elm-xref",
> -    "@elm-tooling/elm-language-server"
> +    "elm-test",
> +    "elm-upgrade",
> +    "elm-verify-examples",
> +    "elm-xref"

just a bit of sorting
