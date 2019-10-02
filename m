From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HTSeq: init at 0.11.2
Date: Wed, 02 Oct 2019 20:00:53 +0000
Message-ID: <70237.rc330743400@nixpkgs.nixlore.dev>
In-Reply-To: <70237.patch.701a4901e93d@nixpkgs.nixlore.dev>
References: <70237@nixpkgs.nixlore.dev> <70237.patch.701a4901e93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70237#discussion_r330743400
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HTSeq/default.nix b/pkgs/development/python-modules/HTSeq/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchPypi, cython, numpy, pysam, matplotlib
> +}:
> +buildPythonPackage rec {
> +  version = "0.11.2";
> +  pname = "HTSeq";
> +  name = "${pname}-${version}";

is this line needed?
