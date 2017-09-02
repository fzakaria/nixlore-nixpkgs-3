From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicityBackup module: init at v1.3.0
Date: Sat, 02 Sep 2017 11:16:48 +0000
Message-ID: <28850.rc136693982@nixpkgs.nixlore.dev>
In-Reply-To: <28850.patch.3bc26848bcbf@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev> <28850.patch.3bc26848bcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850#discussion_r136693982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity-backup-sh/default.nix b/pkgs/tools/backup/duplicity-backup-sh/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchFromGitHub, makeWrapper
> +, bash, coreutils, gawk, gnugrep, which
> +, duplicity, gnupg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "duplicity-backup-sh-${version}";
> +  version = "v1.3.0";

The `v` is not supposed to be in the `version` part.
