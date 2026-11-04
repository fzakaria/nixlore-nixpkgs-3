From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 15:50:28 +0000
Message-ID: <582923.rc4469799622@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4469010336@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4469010336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469799622
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104155028.-0a2UMeisbFUiTdkthc1KO3jG_yH4Sa3HjrQGfBRhc8@z>

> diff --git a/pkgs/development/python-modules/hassette-client/default.nix b/pkgs/development/python-modules/hassette-client/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    aiohttp
> +    hassette-wire
> +    pydantic
> +  ];
> +
> +  pythonImportsCheck = [ "hassette_client" ];

Enabled, 275 tests pass.
