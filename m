From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:28:14 +0000
Message-ID: <78772.rc372489836@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372489836
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      general GTO integrals for quantum chemistry
> +    '';
> +    longDescription = ''
> +      libcint is an open source library for analytical Gaussian integrals.
> +      It provides C/Fortran API to evaluate one-electron / two-electron
> +      integrals for Cartesian / real-spheric / spinor Gaussian type functions.
> +    '';
> +    homepage = http://wiki.sunqm.net/libcint;

URLs should now be quoted https://github.com/NixOS/rfcs/pull/45, please update the rest
```suggestion
    homepage = "http://wiki.sunqm.net/libcint";
```
