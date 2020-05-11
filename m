From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Mon, 11 May 2020 17:39:40 +0000
Message-ID: <87450.rc423208039@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r423208039
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -497,8 +615,8 @@ buildPythonPackage rec {
>  }
>  ```
>  
> -It takes an argument `buildPythonPackage`.
> -We now call this function using `callPackage` in the definition of our environment
> +It takes an argument `buildPythonPackage`. We now call this function using
> +`callPackage` in the definition of our environment

shouldn't we suggest `python3Packages.callPackage` here?
