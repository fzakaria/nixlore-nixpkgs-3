From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.nox: fix build
Date: Sat, 26 Dec 2026 15:50:45 +0000
Message-ID: <606980.rc5061455692@nixpkgs.nixlore.dev>
In-Reply-To: <606980.patch.44af7f131dfc@nixpkgs.nixlore.dev>
References: <606980@nixpkgs.nixlore.dev> <606980.patch.44af7f131dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606980#discussion_r5061455692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
> @@ -38,6 +39,13 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-c845eFRmSLvkQet6sUM9fsRUdr+LoGkMj25LFAWeIuw=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

A comment would have been nice.
