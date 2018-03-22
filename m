From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Thu, 22 Mar 2018 08:42:36 +0000
Message-ID: <37566.rc176340984@nixpkgs.nixlore.dev>
In-Reply-To: <37566.rc176231493@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev> <37566.rc176231493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#discussion_r176340984
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face_recognition/default.nix b/pkgs/development/python-modules/face_recognition/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, face_recognition_models, scipy, stdenv, flake8, tox
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "face_recognition";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {

@Ma27 Did you open an issue?
