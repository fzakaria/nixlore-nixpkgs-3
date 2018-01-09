From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak
Date: Tue, 09 Jan 2018 15:20:44 +0000
Message-ID: <33640.rc160434918@nixpkgs.nixlore.dev>
In-Reply-To: <33640.rc160336959@nixpkgs.nixlore.dev>
References: <33640@nixpkgs.nixlore.dev> <33640.rc160336959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33640#discussion_r160434918
X-GitHub-Login: veprbl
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

@andir No I can’t. The version I chose matching slurm 17.02. The latest pyslurm will require slurm 17.11

Also note that this targets stable.
