From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache: strip extra dirs.
Date: Tue, 19 Apr 2016 12:08:49 +0000
Message-ID: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apache keeps reference to build-time paths in /include files.
I bet these files could be simply removed, but creating a dev output works just as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14823
base-commit: b42bff4630b9a67a5a8edb14bcdcae2790f502f2
