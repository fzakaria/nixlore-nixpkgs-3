From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Fri, 02 Feb 2018 10:10:38 +0000
Message-ID: <34473.rc165605334@nixpkgs.nixlore.dev>
In-Reply-To: <34473.patch.096a07f5e274@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev> <34473.patch.096a07f5e274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#discussion_r165605334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/can/default.nix b/pkgs/development/python-modules/can/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1c6zfd29ck9ffdklfb5xgxvfl52xdaqd89isykkypm1ll97yk2fs";
> +  };
> +
> +  propagatedBuildInputs =
> +    [ nose
> +      mock

`checkInputs`
