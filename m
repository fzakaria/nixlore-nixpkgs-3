From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.coconut init at 1.4.0
Date: Wed, 30 Jan 2019 16:55:39 +0000
Message-ID: <54952.rc252345515@nixpkgs.nixlore.dev>
In-Reply-To: <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev> <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952#discussion_r252345515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/12/44/83d1db0d6a48a16ae53cc7bfa78e21bbccfc9df598fbc9de49a55df02c57/coconut-1.4.0.tar.gz";
> +    sha256 = "b192c71022702b60b4c8c8dac06321a4a82e21c237ba2bb71d2edebb7540b8a9";
> +  };
> +
> +  doCheck = false;

Why?
