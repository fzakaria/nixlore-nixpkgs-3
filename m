From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] gitlab: 9.4.3 -> 9.4.5
Date: Thu, 07 Sep 2017 10:32:34 +0000
Message-ID: <29074.patch.40001503c007@nixpkgs.nixlore.dev>
In-Reply-To: <29074@nixpkgs.nixlore.dev>
References: <29074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29074/commits/40001503c00713273bebd862fe5b58eba5093709
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55bc0c38368e6107acedf0385f107c05823b0fe9)
---
 .../version-management/gitlab/default.nix     |    4 +-
 .../version-management/gitlab/package.json    |   88 +
 .../version-management/gitlab/yarn.lock       | 5939 ++++++++++++
 .../version-management/gitlab/yarn.nix        | 8501 +++++++++++++++++
 4 files changed, 14530 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitlab/package.json
 create mode 100644 pkgs/applications/version-management/gitlab/yarn.lock
 create mode 100644 pkgs/applications/version-management/gitlab/yarn.nix

[nixlore: this patch is 487356 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/package.json b/pkgs/applications/version-management/gitlab/package.json
diff --git a/pkgs/applications/version-management/gitlab/yarn.lock b/pkgs/applications/version-management/gitlab/yarn.lock
diff --git a/pkgs/applications/version-management/gitlab/yarn.nix b/pkgs/applications/version-management/gitlab/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/40001503c00713273bebd862fe5b58eba5093709.patch
