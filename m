From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 12 May 2019 18:43:21 +0000
Message-ID: <61348.rc283148841@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc283145363@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc283145363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r283148841
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch b/pkgs/development/compilers/llvm/8/clang/clang_qtcreator_support.patch
> @@ -0,0 +1,334 @@
> +diff --git a/tools/driver/CMakeLists.txt b/tools/driver/CMakeLists.txt

Unfortunately no, qt maintain separate version of clang in their own git, and afaik deliver it through their installer package (binary .run file). It's is possible, however, to fetch patch directly from their tracker by [link](https://code.qt.io/cgit/clang/clang.git/patch/?id=7f349701d3ea0c47be3a43e265699dddd3fd55cf). Please let me know if i should do it this way.
