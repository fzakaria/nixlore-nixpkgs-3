From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Updating android sdk and related tools to version 26.
Date: Sun, 08 Mar 2020 14:38:52 +0000
Message-ID: <36112.rc389375287@nixpkgs.nixlore.dev>
In-Reply-To: <36112.patch.b608f49f8f53@nixpkgs.nixlore.dev>
References: <36112@nixpkgs.nixlore.dev> <36112.patch.b608f49f8f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36112#discussion_r389375287
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
> @@ -12,12 +12,12 @@ let inherit (stdenv.lib) makeLibraryPath; in
>  
>  stdenv.mkDerivation rec {
>    name = "android-sdk-${version}";
> -  version = "25.2.5";
> +  version = "26.0.1";

Seems superseded in current master branch: https://github.com/NixOS/nixpkgs/blob/4120419e10d1edcf9f3835b6e1e3ffe8f285b56d/pkgs/development/mobile/androidenv/generated/packages.nix#L1907-L1920
