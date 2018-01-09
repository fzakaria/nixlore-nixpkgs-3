From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak
Date: Tue, 09 Jan 2018 07:52:20 +0000
Message-ID: <33640.rc160336959@nixpkgs.nixlore.dev>
In-Reply-To: <33640.patch.e5aa7467d4cb@nixpkgs.nixlore.dev>
References: <33640@nixpkgs.nixlore.dev> <33640.patch.e5aa7467d4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33640#discussion_r160336959
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
> @@ -6,12 +6,10 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      repo = "pyslurm";
>      owner = "PySlurm";
> -    rev = "69e4f4fd66003b98ddb7da25613fe641d4ae160d";
> -    sha256 = "051kafkndbniklxyf0drb360aiblnqcf9rqjbvmqh66zrfya1m28";
> +    rev = "a2acbc820da419e308c5817998d2abe78a7b75e6";

There was a version bump in the upstream repo just yesterday (https://github.com/PySlurm/pyslurm/commit/f717492f8e91599ff413a6789872f43c60fe8d6d). Can't you use that?

Also adding the version to the `name` attribute would probably be good.
