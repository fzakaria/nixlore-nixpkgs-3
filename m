From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Wed, 03 Jan 2018 08:58:43 +0000
Message-ID: <31180.rc159380022@nixpkgs.nixlore.dev>
In-Reply-To: <31180.patch.d3c14603d091@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.patch.d3c14603d091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r159380022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-rpc/default.nix b/pkgs/development/python-modules/json-rpc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, tox
> +}:
> +buildPythonApplication rec {
> +
> +  name = "${pname}-${version}";
> +  pname = "json-rpc";
> +  version = "1.10.6";

1.10.8 is available.
