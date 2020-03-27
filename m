From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 27 Mar 2020 20:51:34 +0000
Message-ID: <55797.rc399531545@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.563fe319aea2@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.563fe319aea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r399531545
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ijdnvn101ixwhayd4x4khf73xwhj33vhyv1z8qgchhy8v33j7yv";
> +  };
> +
> +  meta = with lib; {
> +    homepage = https://github.com/mbr/shutilwhich;
> +    description = "shutil.which for legacy below Python 3.3";

with py27 deprecated, do we want to have new package for py<3.3?
