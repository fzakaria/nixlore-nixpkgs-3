From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: openssl 1.0.2 -> openssl 1.1
Date: Mon, 09 Mar 2020 05:12:02 +0000
Message-ID: <82081.rc389465960@nixpkgs.nixlore.dev>
In-Reply-To: <82081.rc389431781@nixpkgs.nixlore.dev>
References: <82081@nixpkgs.nixlore.dev> <82081.rc389431781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82081#discussion_r389465960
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

@marsam, sorry, I must be misunderstanding.  According to https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8973 the swiprolog package is using openssl_1_0_2 as of this moment (2020 Mar 09 05:09 UTC, commit https://github.com/NixOS/nixpkgs/commit/f32e17d8025679535b4736e97c08a9112c0359a2).  Is this change existing elsewhere in a different PR that has not been merged yet?  Where is openssl already pointing to openssl_1_1?
