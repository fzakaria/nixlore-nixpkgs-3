From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serverlessrepo: init at 0.1.8
Date: Mon, 08 Apr 2019 06:49:40 +0000
Message-ID: <59072.rc272903864@nixpkgs.nixlore.dev>
In-Reply-To: <59072.patch.0d1ec03d1a3e@nixpkgs.nixlore.dev>
References: <59072@nixpkgs.nixlore.dev> <59072.patch.0d1ec03d1a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59072#discussion_r272903864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "severlessrepo";
> +  version = "0.1.8";
> +
> +  src = fetchPypi {
> +    pname = "serverlessrepo";

```suggestion
    inherit pname version;
```
