From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 26 Apr 2019 11:54:35 +0000
Message-ID: <44086.rc278916324@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r278916324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      description = "Scan, index, and archive all of your paper documents";
> +      homepage = https://github.com/the-paperless-project/paperless;
> +      license = licenses.gpl3;
> +      maintainers = [ maintainers.earvstedt ];
> +    };
> +  };
> +
> +  # Use Python 3.6 because dateparser is broken with 3.7 (https://github.com/NixOS/nixpkgs/issues/52766)

No longer true.
