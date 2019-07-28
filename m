From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zfs replication
Date: Sun, 28 Jul 2019 07:48:48 +0000
Message-ID: <65407.rc307989920@nixpkgs.nixlore.dev>
In-Reply-To: <65407.patch.29bdb1c67253@nixpkgs.nixlore.dev>
References: <65407@nixpkgs.nixlore.dev> <65407.patch.29bdb1c67253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65407#discussion_r307989920
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -0,0 +1,43 @@
> +{ buildPythonApplication, click, fetchPypi, hypothesis, mypy, pytest
> +, pytestcov, pytestrunner, stdenv, stringcase
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "zfs-replicate";
> +  version = "1.1.11";
> +  name = "${pname}-${version}";

remove
