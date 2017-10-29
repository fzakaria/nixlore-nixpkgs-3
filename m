From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:05:23 +0000
Message-ID: <30906.rc147572298@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572298
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -670,7 +670,7 @@ src = fetchFromGitHub {
>  patches = [
>    (fetchpatch {
>      name = "fix-check-for-using-shared-freetype-lib.patch";
> -    url = "http://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=8f5d285";
> +    url = "https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=8f5d285";

👍
