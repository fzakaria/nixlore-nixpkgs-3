From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yeelight: init at 0.4.0
Date: Tue, 17 Apr 2018 10:12:56 +0000
Message-ID: <39023.rc182021886@nixpkgs.nixlore.dev>
In-Reply-To: <39023.patch.341d397b0fbb@nixpkgs.nixlore.dev>
References: <39023@nixpkgs.nixlore.dev> <39023.patch.341d397b0fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39023#discussion_r182021886
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18304,6 +18304,21 @@ EOF
>    h11 = callPackage ../development/python-modules/h11 { };
>  
>    python-docx = callPackage ../development/python-modules/python-docx { };
> +
> +  yeelight = buildPythonPackage rec {

Please put the expression in its own file and use `callPackage`.
