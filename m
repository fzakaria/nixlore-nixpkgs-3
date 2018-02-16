From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 19:12:19 +0000
Message-ID: <35039.rc168845469@nixpkgs.nixlore.dev>
In-Reply-To: <35039.patch.4e2c848e949f@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.patch.4e2c848e949f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r168845469
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
> @@ -0,0 +1,60 @@
> +--- /nix/store/lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	1970-01-01 01:00:01.000000000 +0100

This patch looks odd to me, is it possible to avoid referring to store paths here? Perhaps it'd be better to modify the PREFIX define using sed or something instead.
