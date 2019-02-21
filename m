From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vulkan utilities version bump
Date: Thu, 21 Feb 2019 18:36:25 +0000
Message-ID: <56140.rc259060368@nixpkgs.nixlore.dev>
In-Reply-To: <56140.patch.795a66450f43@nixpkgs.nixlore.dev>
References: <56140@nixpkgs.nixlore.dev> <56140.patch.795a66450f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56140#discussion_r259060368
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "KhronosGroup";
>      repo = "Vulkan-Loader";
> -    rev = "b02f64293680c484e1d7ff6ecb88f89277c0dc8c";
> -    sha256 = "1n4vjyxlmi2ygx34srwbvalc5gz95gcsrmdw0k10353xja755gmj";
> +    rev = "15fa85d92454f7823febeb68b56038d427e2a7a4";

There is a git tag for that release.
