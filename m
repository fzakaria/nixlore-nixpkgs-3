From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvpx: refactor & 1.3.0 -> 1.4.0
Date: Fri, 03 Apr 2015 21:34:24 +0000
Message-ID: <7159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7159
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Fixed compilation using clang 3.5+
Fixed building on Darwin
Removed unnecessary optionals simplifying the build~~

@spwhitt @gridaphobe 
~~This should resolve compilation using clang 3.5+ for 1.3.0, and hopefully fixes the build on Darwin.  I also refactored the build to simplify everything as much as possible in case more fixes are needed.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7159
base-commit: 43d114c74b5e945ebfeaf154db664058dc43e61b
