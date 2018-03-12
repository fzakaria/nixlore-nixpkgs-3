From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpp-gsl: treat sign-conversion as warning
Date: Mon, 12 Mar 2018 23:14:39 +0000
Message-ID: <36630.rc173975566@nixpkgs.nixlore.dev>
In-Reply-To: <36630.patch.54c4fc880589@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev> <36630.patch.54c4fc880589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630#discussion_r173975566
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "GSL-unstable";
> -  version = "2017-02-15";
> +  version = "2018-03-06";

You did not update the git revision, so bumping the date is not necessary.
