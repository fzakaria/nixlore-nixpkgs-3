From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Tue, 31 Dec 2019 09:42:03 +0000
Message-ID: <60228.rc362182174@nixpkgs.nixlore.dev>
In-Reply-To: <60228.rc362125614@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.rc362125614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r362182174
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchFromGitHub
> +, nose
> +, docutils
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.9.4";
> +  pname = "python_toolbox";

Ah, thanks. I've also disabled tests on pysnooper with same condition :+1:
