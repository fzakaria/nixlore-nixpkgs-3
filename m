From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: openssl 1.0.2 -> openssl 1.1
Date: Mon, 09 Mar 2020 22:07:38 +0000
Message-ID: <82081.rc389988720@nixpkgs.nixlore.dev>
In-Reply-To: <82081.rc389431781@nixpkgs.nixlore.dev>
References: <82081@nixpkgs.nixlore.dev> <82081.rc389431781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82081#discussion_r389988720
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8966,7 +8966,7 @@ in
>    swift = callPackage ../development/compilers/swift { };
>  
>    swiProlog = callPackage ../development/compilers/swi-prolog {
> -    openssl = openssl_1_0_2;
> +    openssl = openssl_1_1;

Ahh, thanks @vcunat, and sorry for my misunderstanding @marsam.  Yes, no need to override the default with ... the default.
