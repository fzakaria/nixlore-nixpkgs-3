From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Thu, 10 May 2018 17:24:11 +0000
Message-ID: <40189.rc187398858@nixpkgs.nixlore.dev>
In-Reply-To: <40189.patch.5862c6835a32@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev> <40189.patch.5862c6835a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#discussion_r187398858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutables/default.nix b/pkgs/development/python-modules/immutables/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hba0vkqanwfnb5b3rs14bs7schsmczhan5nd93c1i6fzi17glap";
> +  };
> +
> +  meta = {
> +    description = "Capture the outcome of Python function calls.";
> +    homepage = https://github.com/MagicStack/contextvars;

Wrong description and homepage
