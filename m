From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywick: init at 0.5.6
Date: Fri, 14 Feb 2020 21:10:45 +0000
Message-ID: <78733.rc379645802@nixpkgs.nixlore.dev>
In-Reply-To: <78733.rc379276670@nixpkgs.nixlore.dev>
References: <78733@nixpkgs.nixlore.dev> <78733.rc379276670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78733#discussion_r379645802
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, tqdm
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname   = "pywick";
> +  version = "0.5.6";
> +

I find this a bit cluttered, but feel free to ping again if it's become the convention or something.
