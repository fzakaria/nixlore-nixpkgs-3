From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Mon, 17 Feb 2020 03:02:52 +0000
Message-ID: <79235.rc379968497@nixpkgs.nixlore.dev>
In-Reply-To: <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev> <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#discussion_r379968497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freetype-py/default.nix b/pkgs/development/python-modules/freetype-py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +
> +  propagatedBuildInputs = [ freetype ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/rougier/freetype-py;

```suggestion
    homepage = "https://github.com/rougier/freetype-py";
```
