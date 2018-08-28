From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 28 Aug 2018 16:07:44 +0000
Message-ID: <44086.rc213377003@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc213354878@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc213354878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r213377003
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -284,7 +284,9 @@ in {
>  
>    fire = callPackage ../development/python-modules/fire { };
>  
> -  globus-sdk = callPackage ../development/python-modules/globus-sdk { };

Done. Thanks for digging into this, I thought that error came from upstream.
