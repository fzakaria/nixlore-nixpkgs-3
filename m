From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:06:45 +0000
Message-ID: <65775.rc314965621@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.a141544cb587@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.a141544cb587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965621
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruffus/default.nix b/pkgs/development/python-modules/ruffus/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ruffus";
> +  version = "2.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cgat-developers";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
