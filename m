From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 14:49:25 +0000
Message-ID: <582923.rc4469034990@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.827d9a36ee1c@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.827d9a36ee1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469034990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104144925.sFQo6Ldnws5LyoAAQ-2I7E9X4-BYJODcirRL5lBDehU@z>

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

```suggestion
  ]
  ++ uvicorn.optional-dependecies.standard;
```
