From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Boost Updates
Date: Sun, 14 Sep 2014 22:17:02 +0000
Message-ID: <4085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4085
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pushes boost 1.55 -> 1.56. It also splits up boost into the package containing the dynamic / static libraries and a package containing the includes and share. It also splits off the build system into a separate package entirely. I've tested that boost builds fine, however I don't know if packages will build against it correctly. If someone could run all of the dependent builds to make sure everything works with this change, that would be appreciated.

Otherwise this is just an expression clean up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4085
base-commit: 29a62fe2de3fb49f54293306f48948109a190454
