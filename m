From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:03:46 +0000
Message-ID: <65775.rc314965562@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965562
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pytest-helpers-namespace";
> +  version = "2019.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "saltstack";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
