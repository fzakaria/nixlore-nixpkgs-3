From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Sun, 12 Apr 2020 23:54:13 +0000
Message-ID: <84973.rc407268229@nixpkgs.nixlore.dev>
In-Reply-To: <84973.rc407257758@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.rc407257758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r407268229
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pxml/default.nix b/pkgs/development/python-modules/pxml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, six
> +, nose
> +, coverage
> +}:
> + buildPythonPackage rec {
> +  pname = "pxml";
> +  version = "0.2.13";
> +  disabled = pythonAtLeast "3.7";

oops, yes
