From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:01:29 +0000
Message-ID: <73074.rc345999266@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345999266
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apispec/default.nix b/pkgs/development/python-modules/apispec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A pluggable API specification generator. Currently supports the OpenAPI Specification (f.k.a. the Swagger specification";
> +    homepage = https://github.com/marshmallow-code/apispec;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.costrouc ];

I don't think you meant to add costrouc as a maintainer
