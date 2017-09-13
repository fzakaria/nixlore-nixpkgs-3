From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/telepresence: init at 0.65
Date: Wed, 13 Sep 2017 15:42:39 +0000
Message-ID: <29315.rc138659067@nixpkgs.nixlore.dev>
In-Reply-To: <29315.patch.18245fd22268@nixpkgs.nixlore.dev>
References: <29315@nixpkgs.nixlore.dev> <29315.patch.18245fd22268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29315#discussion_r138659067
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchgit, fetchFromGitHub, python3Packages, makeWrapper, git

python3Packages is not used
