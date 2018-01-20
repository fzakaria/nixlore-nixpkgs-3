From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Sat, 20 Jan 2018 11:06:41 +0000
Message-ID: <31180.rc162780101@nixpkgs.nixlore.dev>
In-Reply-To: <31180.rc159380022@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.rc159380022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r162780101
X-GitHub-Login: teto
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

updated
