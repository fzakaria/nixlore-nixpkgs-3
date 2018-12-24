From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: 3.2.1 -> 3.3.0
Date: Mon, 24 Dec 2018 08:10:01 +0000
Message-ID: <52751.rc243797521@nixpkgs.nixlore.dev>
In-Reply-To: <52751.patch.4833732f4e05@nixpkgs.nixlore.dev>
References: <52751@nixpkgs.nixlore.dev> <52751.patch.4833732f4e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52751#discussion_r243797521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -26,11 +26,11 @@ assert i3GapsSupport -> ! i3Support     && jsoncpp != null && i3-gaps != null;
>  
>  stdenv.mkDerivation rec {
>      name = "polybar-${version}";
> -    version = "3.2.1";
> +    version = "3.3.0";
>      src = fetchgit {

```suggestion
     src = fetchFromGitHub {
```
