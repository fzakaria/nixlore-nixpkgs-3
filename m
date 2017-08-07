From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace "Mac OS X" and "OS X" with "macOS"
Date: Mon, 07 Aug 2017 17:25:08 +0000
Message-ID: <27998.rc131714374@nixpkgs.nixlore.dev>
In-Reply-To: <27998.rc131705760@nixpkgs.nixlore.dev>
References: <27998@nixpkgs.nixlore.dev> <27998.rc131705760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27998#discussion_r131714374
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
> @@ -12,7 +12,7 @@ let
>    };
>  
>    SystemVersion = {
> -    ProductName = "Mac OS X";

Version 10.10 is called "OS X", so i corrected it.
I don't know if we could update `ProductVersion` to 10.13 (newest version) and use "macOS" here.

Thanks for the review!
