From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Tue, 08 Oct 2019 07:38:23 +0000
Message-ID: <70372.rc332371010@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331698076@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331698076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r332371010
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ]
> +    ++ lib.optionals (pythonSupport) [
> +      pythonEnv
> +    ]
> +  ;
> +  wafConfigureFlags = [
> +  ]
> +    ++ lib.optionals (pythonSupport) [ "--with-python-bindings" ]

I see, my main motive is that future diffs will be clean and I'd like at least to be consistent with my self.. I appreciate your opinion though. Allow me to mark this conversation as resolved based upon our agreement upon disagreement :relaxed: .
