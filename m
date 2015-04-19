From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Disable sdl2-ttf tests in haskellng packages
Date: Sun, 19 Apr 2015 15:07:00 +0000
Message-ID: <7464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7464
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The testsuite of the sdl2-ttf requires user input to finish, thats why
it should be disabled until a version which fixed this problem is
available on hackage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7464
base-commit: 5c3b8840b33726b880d873e52438da8638ce95c6
