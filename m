From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.secretstorage: drop old dependency
Date: Sun, 19 Apr 2020 17:13:35 +0000
Message-ID: <85571.rc410949049@nixpkgs.nixlore.dev>
In-Reply-To: <85571.patch.c9a77e4d6dd4@nixpkgs.nixlore.dev>
References: <85571@nixpkgs.nixlore.dev> <85571.patch.c9a77e4d6dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85571#discussion_r410949049
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
> @@ -15,7 +15,6 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      cryptography
>      jeepney
> -    pygobject3

you forgot the arg at the top
