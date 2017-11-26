From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Sun, 26 Nov 2017 22:52:13 +0000
Message-ID: <29877.c347045572@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-347045572
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in the same pickle as @ekmecic I actually need to be able to use both `clang` and `gcc` within the same `nix-shell` (@orivej second scenario) This is to compile a mixed Fortran/C++ project. While using `clang++` and `gfortran` works, I also need to test that `g++` and `gfortran` will work.
