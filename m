From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 16 May 2019 17:01:05 +0000
Message-ID: <61438.rc284806847@nixpkgs.nixlore.dev>
In-Reply-To: <61438.r238520468@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.r238520468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r284806847
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libantlr3cpp/default.nix b/pkgs/development/libraries/libantlr3cpp/default.nix
> @@ -0,0 +1,25 @@
> +{stdenv, fetchgit}:
> +
> +stdenv.mkDerivation {
> +  name = "libantlr3cpp-3.5";
> +  src = fetchgit {
> +    url = "https://github.com/antlr/antlr3.git";

Use `fetchFromGitHub` for github repos
