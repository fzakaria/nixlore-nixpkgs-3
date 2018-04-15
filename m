From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Sun, 15 Apr 2018 11:04:08 +0000
Message-ID: <38796.rc181578639@nixpkgs.nixlore.dev>
In-Reply-To: <38796.rc181578281@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev> <38796.rc181578281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#discussion_r181578639
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/makefile.patch b/pkgs/development/libraries/science/math/lcalc/makefile.patch
> @@ -0,0 +1,113 @@
> [...]
> + 
> + 
> +@@ -129,7 +129,8 @@ endif
> + #become clear which libraries the computer can find.
> + 
> + 
> +-INSTALL_DIR= /usr/local
> ++INSTALL_DIR= $(DESTDIR)

Well then just leave it like it is.
