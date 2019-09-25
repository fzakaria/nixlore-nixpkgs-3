From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbt: 1.2.8 -> 1.3.2
Date: Wed, 25 Sep 2019 09:51:04 +0000
Message-ID: <69327.rc328030947@nixpkgs.nixlore.dev>
In-Reply-To: <69327.patch.4e990b2ff58e@nixpkgs.nixlore.dev>
References: <69327@nixpkgs.nixlore.dev> <69327.patch.4e990b2ff58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69327#discussion_r328030947
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
> @@ -2,15 +2,14 @@
> [...]
>    pname = "sbt";
> -  version = "1.2.8";
> +  version = "1.3.2";
>  
>    src = fetchurl {
>      urls = [
> -      "https://dl.bintray.com/sbt/native-packages/sbt/${version}/${pname}-${version}.tgz"
> +      "https://piccolo.link/sbt-${version}.tgz",

This is being used in [https://www.scala-sbt.org/download.html](https://www.scala-sbt.org/download.html)
