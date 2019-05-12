From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 12 May 2019 19:27:55 +0000
Message-ID: <61348.rc283150581@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc283145363@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc283145363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r283150581
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch b/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch
> @@ -0,0 +1,334 @@
> +diff --git a/tools/driver/CMakeLists.txt b/tools/driver/CMakeLists.txt

Yeah that works
