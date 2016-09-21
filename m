From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 20150326.981b7bc1 -> 0.3.1
Date: Wed, 21 Sep 2016 22:20:52 +0000
Message-ID: <18809.rc79945747@nixpkgs.nixlore.dev>
In-Reply-To: <18809.rc79826396@nixpkgs.nixlore.dev>
References: <18809@nixpkgs.nixlore.dev> <18809.rc79826396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18809#discussion_r79945747
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,6 +32,5 @@ stdenv.mkDerivation rec {
>      description = "Build tool that builds code quickly and reliably";
>      license = stdenv.lib.licenses.asl20;
>      maintainers = [ stdenv.lib.maintainers.philandstuff ];
> -    platforms = [ "x86_64-linux" ];

Couldn't find much relevant info when googling around. So yea, I think it'll have to stay `x86_64-linux`  (this patch didn't change that) :/
