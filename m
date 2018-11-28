From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 07:33:55 +0000
Message-ID: <49409.rc236966873@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236488532@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236488532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236966873
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-focus/default.nix b/pkgs/development/python-modules/nose-focus/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, six, nose, nose-of-yeti
> +, nose-pattern-exclude, which }:
> +
> +buildPythonPackage rec {
> +  pname = "nose_focus";

Thanks, fixed now! I just used the "official" PyPI name here as I thought it should be used here, although I used the normalised name elsewhere.
