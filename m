From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 18 Feb 2018 23:59:46 +0000
Message-ID: <35056.rc168971467@nixpkgs.nixlore.dev>
In-Reply-To: <35056.patch.04c371375537@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev> <35056.patch.04c371375537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#discussion_r168971467
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # has unpackaged test dependency pytest-capturelog, should be
> +  # ported to use the now-upstream pytest log capture functionality
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Use requests to talk HTTP via a UNIX domain socket";
> +    homepage = https://github.com/msabramo/requests-unixsocket;
> +    license = licenses.asl2;

Sorry, it should have been `asl20`.
