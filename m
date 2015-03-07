From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Sat, 07 Mar 2015 19:34:20 +0000
Message-ID: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the `leaveDotGit` argument to fetchgit (and probably likewise for `fetchSubmodules`) does not cause the source to be re-fetched / rebuild.

~~I could imagine using these in the (internal) `outputHash` maybe?~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6700
