From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-katex: init at 0.5.1
Date: Wed, 27 Nov 2019 18:39:36 +0000
Message-ID: <74345.rc351444606@nixpkgs.nixlore.dev>
In-Reply-To: <74345.patch.29edca679197@nixpkgs.nixlore.dev>
References: <74345@nixpkgs.nixlore.dev> <74345.patch.29edca679197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74345#discussion_r351444606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-katex/default.nix b/pkgs/development/python-modules/sphinxcontrib-katex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  # There are no unit tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Sphinx extension using KaTeX to render math in HTML";
> +    homepage = https://github.com/hagenw/sphinxcontrib-katex;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jluttine ];

```suggestion
    maintainers = with maintainers; [ jluttine ];
```
