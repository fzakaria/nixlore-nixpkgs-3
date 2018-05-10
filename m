From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Thu, 10 May 2018 17:28:51 +0000
Message-ID: <40189.rc187400165@nixpkgs.nixlore.dev>
In-Reply-To: <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev> <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#discussion_r187400165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "046b385nfzkjh0wqmd268p2jkgn9fg6hz40npq7j1w3c8aqzhwvx";
> +  };
> +
> +  propagatedBuildInputs = [ immutables ];
> +
> +  meta = {
> +    description = "Capture the outcome of Python function calls.";

Wrong description
