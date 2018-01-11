From: "dzabraev" <dzabraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 19:58:36 +0000
Message-ID: <33715.rc161060095@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889695@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r161060095
X-GitHub-Login: dzabraev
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

( Maybe I didn't understand what you ask. I'm learning english ... :) )
This tool is not supposed to provide python modules for users.
It provide two execution files: `diff-cover`, `diff-quality`
