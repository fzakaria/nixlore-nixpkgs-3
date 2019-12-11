From: "jitwit" <jitwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-matchable: init at 1.0
Date: Wed, 11 Dec 2019 17:43:06 +0000
Message-ID: <73419.rc356740656@nixpkgs.nixlore.dev>
In-Reply-To: <73419.rc347163845@nixpkgs.nixlore.dev>
References: <73419@nixpkgs.nixlore.dev> <73419.rc347163845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73419#discussion_r356740656
X-GitHub-Login: jitwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/chez-modules/chez-matchable/default.nix b/pkgs/development/chez-modules/chez-matchable/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchgit, chez }:
> +
> +stdenv.mkDerivation {
> +  pname = "chez-matchable";
> +  version = "1.0";
> +
> +  src = fetchgit {

Sorry for the delay, done! (assuming it looks ok now?)
