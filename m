From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: 10.0.2 -> 11.0.1
Date: Fri, 26 Oct 2018 22:12:22 +0000
Message-ID: <48326.rc228678659@nixpkgs.nixlore.dev>
In-Reply-To: <48326.patch.1bd7b98c7975@nixpkgs.nixlore.dev>
References: <48326@nixpkgs.nixlore.dev> <48326.patch.1bd7b98c7975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48326#discussion_r228678659
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8098,10 +8095,10 @@ with pkgs;
>      inherit (darwin) cctools;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices Foundation;
>    };
> -  bazel_jdk10 = callPackage ../development/tools/build-managers/bazel {
> +  bazel_jdk11 = callPackage ../development/tools/build-managers/bazel {

👍
