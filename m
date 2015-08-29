From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 16:11:57 +0000
Message-ID: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from pull request #9505, which is currently a WIP. Getting all of `reposurgeon`'s dependencies working on Darwin is going to take some more investigation, but this one in particular is  a straightforward fix for a build failure and should be merged forthwith.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9526
base-commit: ab6af31ecb72dcdd4f5b41a13c030b1d40889d91
