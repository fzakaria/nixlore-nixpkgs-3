From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 22 Mar 2020 17:44:23 +0000
Message-ID: <61253.rc396121109@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.6c1154f4ed46@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.6c1154f4ed46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r396121109
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorpack/default.nix b/pkgs/development/python-modules/tensorpack/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeBuildInputs = [ setuptools_scm ];
> +
> +  doCheck=false;
> +  /* checkInputs = [
> +    scikitimage
> +    flake8
> +    tensorflow
> +  ]; */

Should be fine to remove.
