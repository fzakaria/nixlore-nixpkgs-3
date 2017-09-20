From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jetbrains packages
Date: Wed, 20 Sep 2017 12:03:17 +0000
Message-ID: <29591.rc139949451@nixpkgs.nixlore.dev>
In-Reply-To: <29591.patch.ac9353b815d8@nixpkgs.nixlore.dev>
References: <29591@nixpkgs.nixlore.dev> <29591.patch.ac9353b815d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29591#discussion_r139949451
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -242,93 +242,93 @@ in
> [...]
> +    version = "2017.1.1"; /* updated by script */
>      description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
>      license = stdenv.lib.licenses.unfree;
>      src = fetchurl {
> -      url = "https://download.jetbrains.com/resharper/Rider-RC-${version}.tar.gz";
> -      sha256 = "37bad69cdfcc4f297b2500a7bb673af7ef8f1fd45baa4eb2fa388d2c4bcb41ee"; /* updated by script */
> +      url = "https://download.jetbrains.com/resharper/JetBrains.Rider-${version}.tar.gz";
> +      sha256 = ""; /* updated by script */

just saw this, should probably be fixed.. I thought I did so already..
