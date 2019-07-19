From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] compilation is done, todo the installation and configuration for cups
Date: Fri, 19 Jul 2019 10:12:23 +0000
Message-ID: <65069.patch.3182b34a74d2@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/3182b34a74d27ba444eb8944d9dd40194578d0c6
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Doc/LICENSE-EN.txt           |  459 ++++++++++++++
 Doc/README-capt-2.71UK.txt   | 1140 ++++++++++++++++++++++++++++++++++
 Doc/guide-capt-2.7xUK.tar.gz |  Bin 0 -> 627860 bytes
 README.md                    |    3 +
 TODO.md                      |    7 +
 capt.nix                     |  126 ++--
 ccpd.service                 |   13 +
 default.nix                  |   61 +-
 8 files changed, 1747 insertions(+), 62 deletions(-)
 create mode 100644 Doc/LICENSE-EN.txt
 create mode 100644 Doc/README-capt-2.71UK.txt
 create mode 100644 Doc/guide-capt-2.7xUK.tar.gz
 create mode 100644 README.md
 create mode 100644 TODO.md
 create mode 100644 ccpd.service

[nixlore: this patch is 930759 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/Doc/LICENSE-EN.txt b/Doc/LICENSE-EN.txt
diff --git a/Doc/README-capt-2.71UK.txt b/Doc/README-capt-2.71UK.txt
diff --git a/Doc/guide-capt-2.7xUK.tar.gz b/Doc/guide-capt-2.7xUK.tar.gz
diff --git a/README.md b/README.md
diff --git a/TODO.md b/TODO.md
diff --git a/capt.nix b/capt.nix
diff --git a/ccpd.service b/ccpd.service
diff --git a/default.nix b/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3182b34a74d27ba444eb8944d9dd40194578d0c6.patch
