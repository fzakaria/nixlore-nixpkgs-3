From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] solc: enable shared libs
Date: Sun, 18 Feb 2018 08:51:23 +0000
Message-ID: <33937.rc168943929@nixpkgs.nixlore.dev>
In-Reply-To: <33937.rc168918176@nixpkgs.nixlore.dev>
References: <33937@nixpkgs.nixlore.dev> <33937.rc168918176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33937#discussion_r168943929
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/shared_install.patch b/pkgs/development/compilers/solc/shared_install.patch
> @@ -0,0 +1,88 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

It's my patch to enable shared solidity libraries build and install.
