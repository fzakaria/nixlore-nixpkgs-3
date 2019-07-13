From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.scuttlebot -> nodePackages.ssb-server, updated nodePackages_10_x
Date: Sat, 13 Jul 2019 11:03:08 +0000
Message-ID: <64697.patch.fe2f4577e618@nixpkgs.nixlore.dev>
In-Reply-To: <64697@nixpkgs.nixlore.dev>
References: <64697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64697/commits/fe2f4577e61868a76e79f8a4e47a6b1a15a311f0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was renamed upstream.
---
 .../development/node-packages/default-v10.nix |    2 +-
 .../node-packages/node-packages-v10.json      |    2 +-
 .../node-packages/node-packages-v10.nix       | 6902 +++++++++--------
 3 files changed, 3539 insertions(+), 3367 deletions(-)

[nixlore: this patch is 444982 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fe2f4577e61868a76e79f8a4e47a6b1a15a311f0.patch
