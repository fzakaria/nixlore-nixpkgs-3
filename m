From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.5 -> 5.6, add docutils and use pyqt56
Date: Thu, 04 Jan 2018 12:17:55 +0000
Message-ID: <30031.rc159639679@nixpkgs.nixlore.dev>
In-Reply-To: <30031.patch.9b9cb0a0385d@nixpkgs.nixlore.dev>
References: <30031@nixpkgs.nixlore.dev> <30031.patch.9b9cb0a0385d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30031#discussion_r159639679
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
> @@ -1,20 +1,20 @@
> -{ stdenv, python3Packages, fetchFromGitHub, makeWrapper, makeDesktopItem }:
> +{ stdenv, python3Packages, pyqt56, fetchFromGitHub, makeWrapper, makeDesktopItem }:

Overriding the Python package set here, replacing the `pyqt5` attribute would be the preferred solution.
