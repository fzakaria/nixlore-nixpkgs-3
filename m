From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 17:55:45 +0000
Message-ID: <64692.rc303254659@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.ce2e58b978dc@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.ce2e58b978dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303254659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regional/default.nix b/pkgs/development/python-modules/regional/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "regional";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "freeman-lab";
> +    repo = "regional";
> +    rev = "e3a29c58982e5cd3d5700131ac96e5e0b84fb981";

```suggestion
    rev = "e3a29c58982e5cd3d5700131ac96e5e0b84fb981"; # no tags in repo
```
