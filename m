From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 01:43:46 +0000
Message-ID: <53472.rc245493592@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quamash/default.nix b/pkgs/development/python-modules/quamash/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy3k, pytest, pyqt5, pyqt ? pyqt5 }:
> +buildPythonPackage rec {
> +  pname = "Quamash";

```suggestion
  pname = "quamash";
```
We also don't like uppercase letters in the `name` attribute

> https://nixos.org/nixpkgs/manual/#sec-package-naming
> Don’t use uppercase letters in the name attribute — e.g., "mplayer-1.0rc2" instead of "MPlayer-1.0rc2".
