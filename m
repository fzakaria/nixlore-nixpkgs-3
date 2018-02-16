From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 20:52:46 +0000
Message-ID: <35039.rc168867355@nixpkgs.nixlore.dev>
In-Reply-To: <35039.rc168845469@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.rc168845469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r168867355
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
> @@ -0,0 +1,60 @@
> +--- /nix/store/lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	1970-01-01 01:00:01.000000000 +0100

i spend 2 days on that. I tried to fix the latest stable first until try to have working library in last time. It took very very long time to compile this stuff, each iteration is very long. It results in a 180MB of compiler + libraries. just to say, the value. I'm using it with caprice32 ... How i see the stuff : "Release early, release often" .
