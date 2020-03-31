From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5,kde,kde-frameworks: update
Date: Tue, 31 Mar 2020 16:10:05 +0000
Message-ID: <83435.rc401037338@nixpkgs.nixlore.dev>
In-Reply-To: <83435.rc400804839@nixpkgs.nixlore.dev>
References: <83435@nixpkgs.nixlore.dev> <83435.rc400804839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83435#discussion_r401037338
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kcmutils/series b/pkgs/development/libraries/kde-frameworks/kcmutils/series
> @@ -1,2 +1 @@
>  kcmutils-follow-symlinks.patch
> -kcmutils-debug-module-loader.patch

I just tried to get things compiling so we know what to look at. But the patches are not very well documented so it's hared to tell why they are needed.

How is this normaly done?
