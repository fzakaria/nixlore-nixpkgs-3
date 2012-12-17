From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Omit OpenGL packages from haskell-platform on OS X?
Date: Mon, 17 Dec 2012 21:46:05 +0000
Message-ID: <219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenGL packages from the haskell platform don't work on OS X. Right now my work-around is to just add the constituent packages manually to my GHC (using the with-packages functionality), but it would be nice to be able to just have the haskell platform only install the parts that actually work on the platform.

Once I find out how conditionals in Nix work, I might propose a patch myself, but that can take a while. :P

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219
