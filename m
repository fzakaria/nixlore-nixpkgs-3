From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Mon, 20 May 2019 13:04:04 +0000
Message-ID: <61094.rc285581238@nixpkgs.nixlore.dev>
In-Reply-To: <61094.rc282214029@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.rc282214029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r285581238
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macropy/default.nix b/pkgs/development/python-modules/macropy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pyxlSupport ? true, pyxl3
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.1.0b2";
> +  pname = "macropy";
> +  disabled = isPy27;
> +

Fixed.
