From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Tue, 25 Feb 2020 06:11:24 +0000
Message-ID: <75772.rc383676114@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028397@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383676114
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, go, fetchurl }:
> +
> +stdenv.mkDerivation rec {

Thanks for linking the repo. I guess in this case where they just bundle all the necessary code in `src/`, and they version that code themselves, it's Ok to use the standard environment's builder.
