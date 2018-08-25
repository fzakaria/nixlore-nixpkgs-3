From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] material science packages (init and update): lammps, python - ase, pymatgen-lammps, lammps-cython, dftfit
Date: Sat, 25 Aug 2018 16:57:02 +0000
Message-ID: <44752.rc212803438@nixpkgs.nixlore.dev>
In-Reply-To: <44752.patch.4716facdd182@nixpkgs.nixlore.dev>
References: <44752@nixpkgs.nixlore.dev> <44752.patch.4716facdd182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44752#discussion_r212803438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, psycopg2
> +}:
> +
> +buildPythonPackage rec {
> +  version = "3.16.2";
> +  pname = "ase";
> +
> +  src = fetchurl {

fetchPypi is the preferred fetcher
