From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 13:23:25 +0000
Message-ID: <34835.rc167434756@nixpkgs.nixlore.dev>
In-Reply-To: <34835.rc167434532@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev> <34835.rc167434532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#discussion_r167434756
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, xorgserver, pytest, i3, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "i3ipc";
> +  version = "1.4.0";
> +
> +  src = fetchurl {

yes, `rev = tag`
