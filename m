From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.google-auth-oauthlib: init at 0.2.0
Date: Fri, 15 Mar 2019 20:43:07 +0000
Message-ID: <57705.rc266140418@nixpkgs.nixlore.dev>
In-Reply-To: <57705.rc266092130@nixpkgs.nixlore.dev>
References: <57705@nixpkgs.nixlore.dev> <57705.rc266092130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57705#discussion_r266140418
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "Google Authentication Library: oauthlib integration";
> +    homepage = https://github.com/GoogleCloudPlatform/google-auth-library-python-oauthlib;
> +    license = lib.licenses.asl20;
> +  };

I added myself as maintainer
