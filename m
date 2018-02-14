From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micawber: init at 0.3.5
Date: Wed, 14 Feb 2018 14:02:39 +0000
Message-ID: <34948.rc168182099@nixpkgs.nixlore.dev>
In-Reply-To: <34948.patch.8ab1db0ff5e4@nixpkgs.nixlore.dev>
References: <34948@nixpkgs.nixlore.dev> <34948.patch.8ab1db0ff5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34948#discussion_r168182099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "micawber";
> +  version = "0.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner  = "coleifer";
> +    repo   = "micawber";
> +    rev    = "4754f0088f452c5227f808321a2abc38745dc248";

`rev = version`
