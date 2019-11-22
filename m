From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:14:09 +0000
Message-ID: <66254.rc349546758@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.f29905dbdf0d@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.f29905dbdf0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349546758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery/default.nix b/pkgs/development/python-modules/cadquery/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    propagatedBuildInputs = [
> +      pyparsing
> +      pythonocc-core-cadquery
> +    ];
> +  
> +    meta = with lib; {
> +      description = "Parametric scripting language for creating and traversing CAD models";
> +      homepage = https://github.com/CadQuery/cadquery;

```suggestion
      homepage = "https://github.com/CadQuery/cadquery";
```
