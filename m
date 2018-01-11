From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 08:29:11 +0000
Message-ID: <33715.rc160889695@nixpkgs.nixlore.dev>
In-Reply-To: <33715.patch.16cc4ff070a9@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.patch.16cc4ff070a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160889695
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff_cover/default.nix b/pkgs/development/python-modules/diff_cover/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, jinja2, jinja2_pluralize, pygments,
> +  six, inflect, mock, nose, coverage, pycodestyle, flake8, pyflakes, git,
> +  pylint, pydocstyle }:
> +
> +buildPythonPackage rec {

Does this tool need to access Python modules of the environment it is used in, or is it just an external tool?
