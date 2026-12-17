From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librum: init at 0.12.1
Date: Thu, 17 Dec 2026 22:29:42 +0000
Message-ID: <293031.rc4970134211@nixpkgs.nixlore.dev>
In-Reply-To: <293031.patch.f29ad97367d2@nixpkgs.nixlore.dev>
References: <293031@nixpkgs.nixlore.dev> <293031.patch.f29ad97367d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293031#discussion_r4970134211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librum/use_mupdf_in_nixpkgs.patch b/pkgs/by-name/li/librum/use_mupdf_in_nixpkgs.patch
> @@ -0,0 +1,109 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index 191ff732..de46f35b 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -71,7 +71,7 @@ endif()
> + 
> + # Dependencies
> + add_subdirectory(libs/rapidfuzz-cpp)

Please unvendor rapidfuzz-cpp.
