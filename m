From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 20:38:01 +0000
Message-ID: <35039.rc168864480@nixpkgs.nixlore.dev>
In-Reply-To: <35039.rc168845469@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.rc168845469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r168864480
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
> @@ -0,0 +1,60 @@
> +--- /nix/store/lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	1970-01-01 01:00:01.000000000 +0100

I don't see the problem here, this line is just to say it's a reference ... you can replace with what you want, the thing is that it a huge directory, so i don' t over copy but diff . I think it could be a good thing to have such store , it shows that you diff from the real nix fetched sources ... anyway ... the better is the worse ennemie of the good. Where should i past my time, fix random reviewer suggestion ...
