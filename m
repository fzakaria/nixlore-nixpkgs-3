From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 13:49:10 +0000
Message-ID: <29541.rc139697184@nixpkgs.nixlore.dev>
In-Reply-To: <29541.rc139627613@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev> <29541.rc139627613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#discussion_r139697184
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm-outputs.patch b/pkgs/development/compilers/llvm/5/llvm-outputs.patch
> @@ -0,0 +1,26 @@
> +diff --git a/tools/llvm-config/llvm-config.cpp b/tools/llvm-config/llvm-config.cpp
> +index 94d426b..37f7794 100644
> +--- a/tools/llvm-config/llvm-config.cpp
> ++++ b/tools/llvm-config/llvm-config.cpp
> +@@ -333,6 +333,21 @@ int main(int argc, char **argv) {
> +     ActiveIncludeOption = "-I" + ActiveIncludeDir;
> +   }
> +

I gc'd my local build of this, whoops, so after that finishes I'll poke at it and check it looks reasonable when compared against the output given by LLVM 4's llvm-config.

If there's anything in particular you'd like to confirm works, LMK.
