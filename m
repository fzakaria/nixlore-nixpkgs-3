From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strategoxt does not build on Mac
Date: Wed, 06 Apr 2016 12:03:10 +0000
Message-ID: <14494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14494
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install Stratego on my Mac, but the build of the dependency `sdf2bundle` failed. I presume that the error is caused by Clang (which is the standard compiler on Mac) and the project only builds with GCC. I also tried to compile the `sdf2bundle` with GCC, but this attempt failed because GCC itself cannot be built on Mac (_sigh_).

Here is the build log for `nix-env -i strategoxt`: https://gist.github.com/svenkeidel/3fb6d9440a00010d6a8718138ee0e09f

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14494
