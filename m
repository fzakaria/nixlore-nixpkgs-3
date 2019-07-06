From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp-with-plugins: Fix build errors with exiv2-0.27.1
Date: Sat, 06 Jul 2019 01:03:15 +0000
Message-ID: <64353.rc300815228@nixpkgs.nixlore.dev>
In-Reply-To: <64353@nixpkgs.nixlore.dev>
References: <64353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64353#discussion_r300815228
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/0001-Add-missing-header-files.patch b/pkgs/applications/graphics/ufraw/0001-Add-missing-header-files.patch
> @@ -0,0 +1,29 @@
> [...]
> +index f03011b..de3bc31 100644
> +--- a/ufraw_exiv2.cc
> ++++ b/ufraw_exiv2.cc
> +@@ -15,9 +15,11 @@
> + #include "ufraw.h"
> +
> + #ifdef HAVE_EXIV2
> ++#include <exiv2/error.hpp>

same as https://github.com/NixOS/nixpkgs/pull/64353/files#r300815211
