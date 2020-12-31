From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 31 Dec 2020 00:13:43 +0000
Message-ID: <85810.rc550361939@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r550361939
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +, yices
> +, pytestCheckHook
> +, z3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "manticore";
> +  version = "0.3.4";

There is a `0.3.5` release, but we can bump it after this PR is merged.
