From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rcfile: init at 0.1.4
Date: Sun, 09 Feb 2020 09:39:35 +0000
Message-ID: <70925.rc376768953@nixpkgs.nixlore.dev>
In-Reply-To: <70925.patch.472380979d8d@nixpkgs.nixlore.dev>
References: <70925@nixpkgs.nixlore.dev> <70925.patch.472380979d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70925#discussion_r376768953
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rcfile/default.nix b/pkgs/development/python-modules/rcfile/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ycbbzx3lshdjjin1lnypknhk7iy2vhr1z7g31y2g9l23dzapg91";
> +  };
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
