From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fs: 0.5.4 -> 2.1.1 refactor move to python-modules
Date: Sat, 13 Oct 2018 13:36:40 +0000
Message-ID: <48171.rc224960373@nixpkgs.nixlore.dev>
In-Reply-To: <48171.patch.3287e88cf0fa@nixpkgs.nixlore.dev>
References: <48171@nixpkgs.nixlore.dev> <48171.patch.3287e88cf0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48171#discussion_r224960373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_os/default.nix b/pkgs/development/python-modules/backports_os/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest discover tests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/pjdelport/backports.os;
> +    description = " Backport of new features in Python's os module ";

spaces
