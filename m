From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 15:50:54 +0000
Message-ID: <582923.rc4469804762@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4469034990@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4469034990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469804762
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104155054.2usjTLL1C_00RqXXhok_owGvFpc3rg2piAkoNQ1MK5s@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    watchfiles
> +    whenever
> +    # uvicorn[standard]
> +    httptools
> +    pyyaml
> +    uvloop
> +    websockets
> +  ];

Done, uses uvicorn.optional-dependencies.standard.
