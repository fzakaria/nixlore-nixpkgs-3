From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KDE: update frameworks and applications
Date: Mon, 13 Feb 2017 08:41:58 +0000
Message-ID: <22698.rc100745089@nixpkgs.nixlore.dev>
In-Reply-To: <22698.rc100693216@nixpkgs.nixlore.dev>
References: <22698@nixpkgs.nixlore.dev> <22698.rc100693216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22698#discussion_r100745089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kpackage/allow-external-paths.patch b/pkgs/development/libraries/kde-frameworks/kpackage/allow-external-paths.patch
> @@ -1,11 +1,11 @@
> [...]
>  @@ -820,7 +820,7 @@ PackagePrivate::PackagePrivate()
>       : QSharedData(),
> -       fallbackPackage(0),
> -       metadata(0),
> +       fallbackPackage(nullptr),
> +       metadata(nullptr),
>  -      externalPaths(false),
>  +      externalPaths(true),

That change was already present in the previous patch. Note which signs are part of the patch and which are GitHub's.
