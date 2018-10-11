From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It doesn't seem to be documented that arguments of stdenv.mkDerivation are passed to build scripts as Bash variables
Date: Thu, 11 Oct 2018 16:57:10 +0000
Message-ID: <48178.c429034630@nixpkgs.nixlore.dev>
In-Reply-To: <48178@nixpkgs.nixlore.dev>
References: <48178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48178#issuecomment-429034630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  To build a package with the standard environment, you use the function `stdenv.mkDerivation`, instead of the primitive built-in function `derivation`, e.g. 

We could rewrite this sentence to make clear `stdenv.mkDerivation` passes it on to `derivation`.
