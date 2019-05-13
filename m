From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 13 May 2019 11:28:40 +0000
Message-ID: <61348.rc283301176@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc283145363@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc283145363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r283301176
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch b/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch
> @@ -0,0 +1,334 @@
> +diff --git a/tools/driver/CMakeLists.txt b/tools/driver/CMakeLists.txt

I tried using fetchpatch, but that fails (that diff is against older version of clang). I suggest leaving patch file as it is now.
