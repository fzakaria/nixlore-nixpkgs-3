From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Sat, 27 Oct 2018 13:00:44 +0000
Message-ID: <49158.rc228712243@nixpkgs.nixlore.dev>
In-Reply-To: <49158.r169054746@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.r169054746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228712243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp_remotes/default.nix b/pkgs/development/python-modules/aiohttp_remotes/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/wikibusiness/aiohttp-remotes;
> +    description = "A set of useful tools for aiohttp.web server";
> +    license = [ licenses.mit ];

```suggestion
    license = licenses.mit;
```
