From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Mon, 02 Sep 2019 19:10:56 +0000
Message-ID: <67897.rc320035187@nixpkgs.nixlore.dev>
In-Reply-To: <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r320035187
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchhg, obs-studio, wayland }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wlrobs";
> +  version = "82e2b93c6f662dfd9d69f7826c0096bef585c3ae";

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

https://nixos.org/nixpkgs/manual/#sec-package-naming
