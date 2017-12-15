From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 23:07:13 +0000
Message-ID: <32651.c352134059@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352134059
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that with sha256 don't run fetchSubmodules, becouse cmake error watch this:


-- Using in-tree libdxfrw
CMake Error at CMakeLists.txt:99 (add_subdirectory):
The source directory
/tmp/nix-build-solvespace-2.x.drv-0/solvespace-b1d87bf/extlib/libdxfrw
does not contain a CMakeLists.txt file.


Without sha256 build sucess. Anybody understand why? If this sha256 wrong error must be early.
