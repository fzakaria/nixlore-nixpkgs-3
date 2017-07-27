From: "remche" <remche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Yade: init at 2017.01a
Date: Thu, 27 Jul 2017 13:41:36 +0000
Message-ID: <26873.rc129843843@nixpkgs.nixlore.dev>
In-Reply-To: <26873.rc129804359@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev> <26873.rc129804359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873#discussion_r129843843
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +    minieigen = pythonPackages.buildPythonPackage rec {
> +      name = "minieigen";
> +
> +      src = fetchFromGitHub {
> +        owner = "eudoxos";
> +        repo = "minieigen";
> +        rev = "7bd0a2e823333477a2172b428a3801d9cae0800f";

no :(
