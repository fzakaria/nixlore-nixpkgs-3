From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 30 Oct 2017 17:37:00 +0000
Message-ID: <30670.c340524017@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-340524017
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmmm ok, so actually with `llvmPackages_4.stdenv.mkDerivation` I get the same (broken) output in both cases.  With the output that I marked as "good" it is not really that good since it actually fails to find some stuff inside "cstdlib.h", probably becaus the second line pointing to the gnu library is actually needed... :/
