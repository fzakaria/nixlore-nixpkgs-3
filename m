From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: cleanup obsolete sdks
Date: Thu, 23 Mar 2017 22:27:05 +0000
Message-ID: <24252.rc107798991@nixpkgs.nixlore.dev>
In-Reply-To: <24252.patch.6414533391f7@nixpkgs.nixlore.dev>
References: <24252@nixpkgs.nixlore.dev> <24252.patch.6414533391f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24252#discussion_r107798991
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11263,7 +11262,6 @@ with pkgs;
>  
>      xcode = callPackage ../os-specific/darwin/xcode {};
>  
> -    osx_sdk = callPackage ../os-specific/darwin/osx-sdk {};

This is used by `smlnj`, maybe it can be replaced by the apple_sdk?
