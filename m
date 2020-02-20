From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumo 1.10.1: fix missing npm dependency
Date: Thu, 20 Feb 2020 18:03:58 +0000
Message-ID: <80655.patch.a8a2337c15f1@nixpkgs.nixlore.dev>
In-Reply-To: <80655@nixpkgs.nixlore.dev>
References: <80655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80655/commits/a8a2337c15f1381ed85bb00153bc4e31cdaaaefa
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clojurescript/lumo/package.json           |    2 +-
 .../node-packages/node-packages-v10.nix       | 3428 +++++++++--------
 2 files changed, 1900 insertions(+), 1530 deletions(-)

[nixlore: this patch is 338606 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a8a2337c15f1381ed85bb00153bc4e31cdaaaefa.patch
