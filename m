From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace "Mac OS X" and "OS X" with "macOS"
Date: Mon, 07 Aug 2017 16:47:02 +0000
Message-ID: <27998.rc131705760@nixpkgs.nixlore.dev>
In-Reply-To: <27998@nixpkgs.nixlore.dev>
References: <27998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27998#discussion_r131705760
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
> @@ -12,7 +12,7 @@ let
>    };
>  
>    SystemVersion = {
> -    ProductName = "Mac OS X";

Hmmm, should you not either leave this alone, or replace it with "macOS"?
