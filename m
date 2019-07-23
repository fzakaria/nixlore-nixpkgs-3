From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Tue, 23 Jul 2019 08:07:50 +0000
Message-ID: <64997.rc306181369@nixpkgs.nixlore.dev>
In-Reply-To: <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r306181369
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools_scm/default.nix b/pkgs/development/python-modules/setuptools_scm/default.nix
> @@ -8,8 +8,6 @@ buildPythonPackage rec {
>      sha256 = "52ab47715fa0fc7d8e6cd15168d1a69ba995feb1505131c3e814eb7087b57358";
>    };
>  
> -  buildInputs = [ pip ];

separate commit
