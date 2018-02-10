From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 14:05:46 +0000
Message-ID: <34809.rc167399861@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167399861
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neovim/default.nix b/pkgs/development/python-modules/neovim/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, greenlet
> +, trollius
> +, pythonOlder
> +, isPyPy
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "neovim";

2 space indentation
