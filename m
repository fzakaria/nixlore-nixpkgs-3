From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.google-auth-oauthlib: init at 0.2.0
Date: Fri, 15 Mar 2019 21:22:44 +0000
Message-ID: <57705.rc266151181@nixpkgs.nixlore.dev>
In-Reply-To: <57705.rc266092130@nixpkgs.nixlore.dev>
References: <57705@nixpkgs.nixlore.dev> <57705.rc266092130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57705#discussion_r266151181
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

Okay, I thought about that, but wasn't sure about the convention to name such commits. I will check the log.
