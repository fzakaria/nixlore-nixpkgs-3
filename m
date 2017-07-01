From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.codecov: init at 2.0.9
Date: Sat, 01 Jul 2017 17:02:12 +0000
Message-ID: <27018.rc125165433@nixpkgs.nixlore.dev>
In-Reply-To: <27018.rc125165298@nixpkgs.nixlore.dev>
References: <27018@nixpkgs.nixlore.dev> <27018.rc125165298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27018#discussion_r125165433
X-GitHub-Login: Zimmi48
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

Do not count on me to maintain this one. I'm not even sure what the package is supposed to be about.
