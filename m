From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 22 Nov 2018 09:20:05 +0000
Message-ID: <50900.rc235650423@nixpkgs.nixlore.dev>
In-Reply-To: <50900.patch.1870492cce71@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev> <50900.patch.1870492cce71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#discussion_r235650423
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drmaa/default.nix b/pkgs/development/python-modules/drmaa/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  doCheck = false; # testing requires a specific DRMAA system running
> +
> +  meta = with lib; {
> +    description = "Python wrapper around the C DRMAA library";
> +    homepage = https://github.com/pygridtools/drmaa-python;
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;

Drop it. Already set by buildPythonPackage.
