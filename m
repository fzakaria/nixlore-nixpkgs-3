From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:02:30 +0000
Message-ID: <65775.rc314965540@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.33aced023eae@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.33aced023eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965540
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hocr-tools/default.nix b/pkgs/development/python-modules/hocr-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "hocr-tools";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tmbdev";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
