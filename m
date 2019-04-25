From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideTools: Use fetchFromGitHub and update meta
Date: Thu, 25 Apr 2019 09:32:13 +0000
Message-ID: <57108.rc278469653@nixpkgs.nixlore.dev>
In-Reply-To: <57108.rc266389157@nixpkgs.nixlore.dev>
References: <57108@nixpkgs.nixlore.dev> <57108.rc266389157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57108#discussion_r278469653
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/tools.nix b/pkgs/development/python-modules/pyside/tools.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {

The "PySide Tools" packet is not available via pypi/pip as it seems (and it does not have a ```setup.py``` either to support it). 

I am not sure why the archive should not be stable, as it is based on a tagged GitHub release. I replaced the fetch function however with the GitHub specific one.

I also dropped the old comment.
