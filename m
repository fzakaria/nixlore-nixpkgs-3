From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Sat, 27 Oct 2018 13:01:03 +0000
Message-ID: <49158.rc228712248@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.1f1bd5c8e805@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.1f1bd5c8e805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228712248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioh2/default.nix b/pkgs/development/python-modules/aioh2/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ h2 priority ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/decentfox/aioh2;
> +    description = "HTTP/2 implementation with hyper-h2 on Python 3 asyncio";
> +    license = [ licenses.bsd3 ];

```suggestion
    license = licenses.bsd3;
```
