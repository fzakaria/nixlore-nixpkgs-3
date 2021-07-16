From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 16 Jul 2021 05:06:41 +0000
Message-ID: <77383.rc670968436@nixpkgs.nixlore.dev>
In-Reply-To: <77383.patch.73f03b6e0d80@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.patch.73f03b6e0d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r670968436
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, lib, pam, python3, libxslt, perl, ArchiveZip, box2d, gettext
> +{ stdenv, fetchurl, fetchFromGitHub, lib, pam, python3, libxslt, perl, ArchiveZip, box2d, gettext

```suggestion
{ stdenv, fetchurl, fetchFromGitHub, fetchpatch, lib, pam, python3, libxslt, perl, ArchiveZip, box2d, gettext
```
needed for collabora's override.nix
