From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5,kde,kde-frameworks: update
Date: Tue, 31 Mar 2020 14:27:18 +0000
Message-ID: <83435.rc400957784@nixpkgs.nixlore.dev>
In-Reply-To: <83435.rc400804839@nixpkgs.nixlore.dev>
References: <83435@nixpkgs.nixlore.dev> <83435.rc400804839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83435#discussion_r400957784
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kcmutils/series b/pkgs/development/libraries/kde-frameworks/kcmutils/series
> @@ -1,2 +1 @@
>  kcmutils-follow-symlinks.patch
> -kcmutils-debug-module-loader.patch

We need to find out where that code went and apply the patch there. It may even have moved to a different library, unfortunately.
