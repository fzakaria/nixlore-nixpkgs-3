From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: openssl 1.0.2 -> openssl 1.1
Date: Tue, 17 Mar 2020 02:55:34 +0000
Message-ID: <82081.rc393417276@nixpkgs.nixlore.dev>
In-Reply-To: <82081.rc389431781@nixpkgs.nixlore.dev>
References: <82081@nixpkgs.nixlore.dev> <82081.rc389431781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82081#discussion_r393417276
X-GitHub-Login: marsam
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

@kquick sorry, I should have been more clear
