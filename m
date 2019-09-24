From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbt: 1.2.8 -> 1.3.2
Date: Tue, 24 Sep 2019 09:51:20 +0000
Message-ID: <69327.rc327525259@nixpkgs.nixlore.dev>
In-Reply-To: <69327.rc327408390@nixpkgs.nixlore.dev>
References: <69327@nixpkgs.nixlore.dev> <69327.rc327408390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69327#discussion_r327525259
X-GitHub-Login: Mic92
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

@regadas is it possible that the bintray archive is different from the github one?
