From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: Use fetchFromGitHub and update meta
Date: Mon, 18 Mar 2019 11:05:21 +0000
Message-ID: <57108.rc266389494@nixpkgs.nixlore.dev>
In-Reply-To: <57108.rc266389157@nixpkgs.nixlore.dev>
References: <57108@nixpkgs.nixlore.dev> <57108.rc266389157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57108#discussion_r266389494
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/tools.nix b/pkgs/development/python-modules/pyside/tools.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {

Maybe drop the old comment above as well.
