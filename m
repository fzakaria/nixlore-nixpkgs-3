From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Thu, 12 Apr 2018 11:44:46 +0000
Message-ID: <38781.rc181051928@nixpkgs.nixlore.dev>
In-Reply-To: <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r181051928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    cython
> +  ];
> +
> +  nativeBuildInputs = [
> +    sphinx

I don't think the docs are built, so you can just leave this out.
