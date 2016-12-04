From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rewrite buildPythonPackage, support `flit` format
Date: Sun, 04 Dec 2016 11:09:16 +0000
Message-ID: <20894.rc90775059@nixpkgs.nixlore.dev>
In-Reply-To: <20894.patch.d228d528707d@nixpkgs.nixlore.dev>
References: <20894@nixpkgs.nixlore.dev> <20894.patch.d228d528707d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20894#discussion_r90775059
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31325,4 +31370,41 @@ in {
> [...]
> +      description = "Read and write ZIP files - backport of the zipfile module from Python 3.6";
> +      homepage = https://gitlab.com/takluyver/zipfile36;
> +      license = licenses.psfl;
> +      maintainer = maintainers.fridh;
> +    };
> +  };
> +
> +  requests_download_flit = buildPythonPackage rec {

this is just an example and will be removed
