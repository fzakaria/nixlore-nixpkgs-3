From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 17:56:49 +0000
Message-ID: <64692.rc303254698@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.3c4b88e4d1a3@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.3c4b88e4d1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303254698
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/showit/default.nix b/pkgs/development/python-modules/showit/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "showit";
> +  version = "1.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "freeman-lab";
> +    repo = "showit";
> +    rev = "ef76425797c71fbe3795b4302c49ab5be6b0bacb";

```suggestion
    rev = "ef76425797c71fbe3795b4302c49ab5be6b0bacb"; # no tags in repo
```
