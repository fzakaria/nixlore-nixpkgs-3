From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbt: 1.2.8 -> 1.3.2
Date: Thu, 26 Sep 2019 08:48:27 +0000
Message-ID: <69327.rc328503362@nixpkgs.nixlore.dev>
In-Reply-To: <69327.rc327408390@nixpkgs.nixlore.dev>
References: <69327@nixpkgs.nixlore.dev> <69327.rc327408390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69327#discussion_r328503362
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    src = fetchurl {
>      urls = [
>        "https://dl.bintray.com/sbt/native-packages/sbt/${version}/${pname}-${version}.tgz"
>        "https://github.com/sbt/sbt/releases/download/v${version}/sbt-${version}.tgz"
>        "https://cocl.us/sbt-${version}.tgz"
>      ];
> -    sha256 = "0n7yghnb1q3lyjpv721znvslk5lwib7y84mxwz66yv8p84jj3fcv";
> +    sha256 = "1ncjc4yrnhp2kc5xw3ismnyx5n71541760rzs81hxi8x8vi36x5b";

I'll have a better look at this later ... looks like smth else might be broken?
