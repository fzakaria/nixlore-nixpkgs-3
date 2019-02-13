From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: 2.2.2 -> 2.2.4
Date: Wed, 13 Feb 2019 23:13:01 +0000
Message-ID: <54792.rc256630700@nixpkgs.nixlore.dev>
In-Reply-To: <54792.patch.35a773352935@nixpkgs.nixlore.dev>
References: <54792@nixpkgs.nixlore.dev> <54792.patch.35a773352935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54792#discussion_r256630700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pybind11/no_test_cmake_build.patch b/pkgs/development/libraries/pybind11/no_test_cmake_build.patch
> @@ -0,0 +1,8 @@
> +--- a/tests/CMakeLists.txt	2019-01-28 14:13:55.822119328 +0100
> ++++ b/tests/CMakeLists.txt	2019-01-28 14:14:06.741161928 +0100
> +@@ -233,4 +233,4 @@
> + add_subdirectory(test_embed)
> + 
> + # Test CMake build using functions and targets from subdirectory or installed location
> +-add_subdirectory(test_cmake_build)
> ++#add_subdirectory(test_cmake_build)

```suggestion
```
