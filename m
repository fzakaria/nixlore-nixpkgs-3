From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Mon, 14 Dec 2026 20:40:43 +0000
Message-ID: <600199.rc4919895560@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4919895560
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214204043.YjOI3yZtk7Rwz-w1OKaKlFK6eKJeUJR8v2RQN7paghk@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    numexpr
> +    numpy
> +    scipy
> +    xarray
> +  ];
> +
> +  doCheck = true;
> +

```suggestion
```

Nit: This is already true by default for Python packages.
