From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 19:48:53 +0000
Message-ID: <76631.rc362938332@nixpkgs.nixlore.dev>
In-Reply-To: <76631.patch.b4f81b962857@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.patch.b4f81b962857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362938332
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-identity/default.nix b/pkgs/development/python-modules/azure-identity/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mock
> +    msal
> +    msal-extensions
> +    msrest
> +    msrestazure
> +  ];
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled. Please do this with all packages.
