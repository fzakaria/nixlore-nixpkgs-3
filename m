From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacegun: init at 0.3.3
Date: Sun, 06 Oct 2019 12:49:12 +0000
Message-ID: <70526.patch.10f8ff8b6ec7@nixpkgs.nixlore.dev>
In-Reply-To: <70526@nixpkgs.nixlore.dev>
References: <70526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70526/commits/10f8ff8b6ec784ab8cdef3a87129674d743fa119
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spacegun/default.nix   |    27 +
 .../cluster/spacegun/generate-dependencies.sh |    10 +
 .../cluster/spacegun/node-composition.nix     |    17 +
 .../cluster/spacegun/node-packages.nix        | 11420 ++++++++++++++++
 .../networking/cluster/spacegun/package.json  |     3 +
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 11479 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/spacegun/default.nix
 create mode 100644 pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
 create mode 100644 pkgs/applications/networking/cluster/spacegun/node-composition.nix
 create mode 100644 pkgs/applications/networking/cluster/spacegun/node-packages.nix
 create mode 100644 pkgs/applications/networking/cluster/spacegun/package.json

[nixlore: this patch is 429047 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/package.json b/pkgs/applications/networking/cluster/spacegun/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/10f8ff8b6ec784ab8cdef3a87129674d743fa119.patch
