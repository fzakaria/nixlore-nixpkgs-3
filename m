From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Tue, 31 Mar 2020 20:28:48 +0000
Message-ID: <83892.rc401194720@nixpkgs.nixlore.dev>
In-Reply-To: <83892.rc401192025@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev> <83892.rc401192025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#discussion_r401194720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests
> +    aiohttp
> +    oauthlib
> +  ];
> +
> +  # see https://github.com/WolframResearch/WolframClientForPython/issues/18
> +  doCheck = false;
> +

Cool :) Had no idea these existed.
