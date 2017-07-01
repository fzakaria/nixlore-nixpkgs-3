From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.codecov: init at 2.0.9
Date: Sat, 01 Jul 2017 16:55:38 +0000
Message-ID: <27018.rc125165298@nixpkgs.nixlore.dev>
In-Reply-To: <27018.patch.185d14008003@nixpkgs.nixlore.dev>
References: <27018@nixpkgs.nixlore.dev> <27018.patch.185d14008003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27018#discussion_r125165298
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  patchPhase = ''
> +    sed -i 's/, "argparse"//' setup.py
> +  '';
> +
> +  meta = {
> +    description = "Python report uploader for Codecov";
> +    homepage = https://codecov.io/;
> +    license = stdenv.lib.licenses.asl20;

maintainer?
