From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Sat, 27 Jul 2019 10:28:44 +0000
Message-ID: <65234.rc307961227@nixpkgs.nixlore.dev>
In-Reply-To: <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev> <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#discussion_r307961227
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  disabled = !isPy3k;
> +
> +  meta = {
> +    description = "A Python CAS library";
> +    homepage    = "https://diofant.readthedocs.io/";
> +    license     = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ suhr ];

```suggestion
    maintainers = with maintainers; [ suhr ];
```
