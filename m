From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Use jailbreak to deal with over-specified version restrictions in Cabal builds
Date: Thu, 06 Sep 2012 15:20:25 +0000
Message-ID: <124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jailbreak` is a tool to drop all versions restrictions on build dependencies from Cabal files. Use of that tool makes it a lot easier to perform updates. Until now, I've manually patched Cabal files with `sed` to achieve the same effect. Please provide feedback whether you like this solution or not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124
base-commit: 1037089c55bd73a74cd21f71f99b03794b356515
