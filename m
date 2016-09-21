From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 20150326.981b7bc1 -> 0.3.1
Date: Wed, 21 Sep 2016 22:18:41 +0000
Message-ID: <18809.rc79945450@nixpkgs.nixlore.dev>
In-Reply-To: <18809.rc79826396@nixpkgs.nixlore.dev>
References: <18809@nixpkgs.nixlore.dev> <18809.rc79826396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18809#discussion_r79945450
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,6 +32,5 @@ stdenv.mkDerivation rec {
>      description = "Build tool that builds code quickly and reliably";
>      license = stdenv.lib.licenses.asl20;
>      maintainers = [ stdenv.lib.maintainers.philandstuff ];
> -    platforms = [ "x86_64-linux" ];

for what it's worth, I'm fine with not using nix to install bazel on darwin.  It's very self-contained so I don't mind doing it "the normal way".
