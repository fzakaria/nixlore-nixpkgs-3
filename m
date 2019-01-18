From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 19:22:22 +0000
Message-ID: <53782.rc249158001@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc249139824@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc249139824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r249158001
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pprintpp/default.nix b/pkgs/development/python-modules/pprintpp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  patches =
> +    let
> +      # https://github.com/wolever/pprintpp/pull/21
> +      nose-parameterized-patch = fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/wolever/pprintpp/pull/21.patch";
> +        sha256 = "0k7lfbyqi3fi4zcjnv9rm4kc22ip9bq9jvc50h3dbq1r5w428y92";
> +      };
> +    in [ nose-parameterized-patch ];

But won't it be what we want it to be? And if I force push won't that commit maybe go away?
