From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dj-static: init at 0.0.6
Date: Sat, 01 Oct 2022 04:36:09 +0000
Message-ID: <64527.rc985047998@nixpkgs.nixlore.dev>
In-Reply-To: <64527.rc919113333@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev> <64527.rc919113333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527#discussion_r985047998
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/static3/default.nix b/pkgs/development/python-modules/static3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "static3";
> +  version = "0.7.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1j275ys1byh8w55nginyjflxr4rmgrzfy2xj5sphfmf79g342ik7";
> +  };

Fixed! Thanks!
