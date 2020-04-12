From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Sun, 12 Apr 2020 21:08:31 +0000
Message-ID: <84973.rc407252436@nixpkgs.nixlore.dev>
In-Reply-To: <84973.rc407230455@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.rc407230455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r407252436
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/globre/default.nix b/pkgs/development/python-modules/globre/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, pythonAtLeast
> +, buildPythonPackage
> +, fetchPypi
> +, nose
> +, coverage
> +}:
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

:+1:
