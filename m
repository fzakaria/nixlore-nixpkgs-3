From: "ben-z" <ben-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20160208 -> 20170218
Date: Sat, 11 Mar 2017 17:39:16 +0000
Message-ID: <23763.rc105538230@nixpkgs.nixlore.dev>
In-Reply-To: <23763.patch.1252a3707bae@nixpkgs.nixlore.dev>
References: <23763@nixpkgs.nixlore.dev> <23763.patch.1252a3707bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23763#discussion_r105538230
X-GitHub-Login: ben-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/closure/default.nix b/pkgs/development/compilers/closure/default.nix
> @@ -16,9 +16,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/share/java $out/bin
>      tar -xzf $src
> -    cp -r compiler.jar $out/share/java/
> +    cp -r closure-compiler-v${version}.jar $out/share/java/

File naming convention has changed since our last update
