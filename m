From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcv: 0.4.2 -> 0.5.2
Date: Sat, 11 Nov 2017 01:26:46 +0000
Message-ID: <31493.rc150369348@nixpkgs.nixlore.dev>
In-Reply-To: <31493.rc150310818@nixpkgs.nixlore.dev>
References: <31493@nixpkgs.nixlore.dev> <31493.rc150310818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31493#discussion_r150369348
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sdcv/utils.hpp.patch b/pkgs/applications/misc/sdcv/utils.hpp.patch
> @@ -1,10 +0,0 @@
> ---- a/src/utils.hpp
> -+++ b/src/utils.hpp
> -@@ -2,6 +2,7 @@
> - #define _UTILS_HPP_
> -
> - #include <string>
> -+#include <cstdlib>

Travis passes.
