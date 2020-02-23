From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyfribidi: fix build
Date: Sun, 23 Feb 2020 15:21:31 +0000
Message-ID: <80838.rc383013396@nixpkgs.nixlore.dev>
In-Reply-To: <80838.patch.a517238f9f16@nixpkgs.nixlore.dev>
References: <80838@nixpkgs.nixlore.dev> <80838.patch.a517238f9f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80838#discussion_r383013396
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfribidi/pyfribidi-clang.patch b/pkgs/development/python-modules/pyfribidi/pyfribidi-clang.patch
> @@ -0,0 +1,17 @@
> +diff --git a/pyfribidi.c b/pyfribidi.c
> +index 9a0120d..238134a 100644
> +--- a/pyfribidi.c

Nice, could you please try to upstream this?
