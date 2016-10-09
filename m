From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afpfs-ng: init at 0.8.2
Date: Sun, 09 Oct 2016 08:04:02 +0000
Message-ID: <19373.rc82517350@nixpkgs.nixlore.dev>
In-Reply-To: <19373.patch.8546928f69bb@nixpkgs.nixlore.dev>
References: <19373@nixpkgs.nixlore.dev> <19373.patch.8546928f69bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19373#discussion_r82517350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/afpfs-ng/default.nix b/pkgs/tools/filesystems/afpfs-ng/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchgit, fuse, readline, libgcrypt, gmp }:
> +
> +stdenv.mkDerivation rec {
> +  name = "afpfs-ng-${version}";
> +  version = "0.8.2";
> +
> +  src = fetchgit {

Can `fetchFromGitHub` be used here?
