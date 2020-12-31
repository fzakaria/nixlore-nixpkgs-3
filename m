From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 31 Dec 2020 00:13:14 +0000
Message-ID: <85810.rc550361876@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r550361876
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    "test_plugin"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Symbolic execution tool for analysis of smart contracts and binaries";
> +    homepage = "https://github.com/trailofbits/manticore";
> +    changelog = "https://github.com/trailofbits/manticore/releases/tag/${version}";
> +    license = licenses.agpl3;

This is deprecated, use either `licenses.agpl3Only` or `licenses.agpl3Plus`.
