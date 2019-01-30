From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.coconut init at 1.4.0
Date: Wed, 30 Jan 2019 16:52:32 +0000
Message-ID: <54952.rc252344079@nixpkgs.nixlore.dev>
In-Reply-To: <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev> <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952#discussion_r252344079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    pyparsing
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://coconut-lang.org";
> +    license = "Apache-2.0";
> +    description = "Simple, elegant, Pythonic functional programming.";
> +    maintainers = with lib.maintainers; [ bbarker ];

```suggestion
    maintainers = with maintainers; [ bbarker ];
```
