From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjpeg 6.2: missing patches
Date: Fri, 11 Nov 2016 02:49:54 +0000
Message-ID: <20330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20330
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To help out with #4491 I just came across `libjpeg62`, which builds using two patches that no longer exist. (and it can therefore not be built anymore)
A derivation called `warsow` depends on this version (seems to be a game).
The patches are Darwin-only.

I don't have a Darwin machine that I can experiment with. 
Judging by how long the `warsow` derivation has not been updated (except for mass-replacements), I would suggest removing both it and `libjpeg62`.

/cc maintainer @astsmtl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20330
