From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 2018-11-25
Date: Tue, 09 Apr 2019 01:08:01 +0000
Message-ID: <55762.rc273292703@nixpkgs.nixlore.dev>
In-Reply-To: <55762.patch.fc7a0a2715fc@nixpkgs.nixlore.dev>
References: <55762@nixpkgs.nixlore.dev> <55762.patch.fc7a0a2715fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55762#discussion_r273292703
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qjournalctl/default.nix b/pkgs/applications/misc/qjournalctl/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, qtbase, qmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qjournalctl";
> +  version = "2018-11-25";

https://nixos.org/nixpkgs/manual/
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
