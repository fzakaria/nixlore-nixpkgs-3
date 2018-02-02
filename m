From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Fri, 02 Feb 2018 21:33:26 +0000
Message-ID: <34532.rc165765745@nixpkgs.nixlore.dev>
In-Reply-To: <34532.patch.37680b046ce6@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev> <34532.patch.37680b046ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#discussion_r165765745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ bzip2 lzma zlib ];
> +
> +  checkPhase = "py.test";
> +
> +  meta = {
> +    homepage = http://pysam.readthedocs.io/;
> +    description = "a python module for reading, manipulating and writing genome data sets";

Captialize fist character please: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
