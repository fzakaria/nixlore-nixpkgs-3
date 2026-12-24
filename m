From: "nima" <113363856+nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersync: init at 20.4.0
Date: Thu, 24 Dec 2026 13:47:28 +0000
Message-ID: <606922.patch.dcf9e90efd20@nixpkgs.nixlore.dev>
In-Reply-To: <606922@nixpkgs.nixlore.dev>
References: <606922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606922/commits/dcf9e90efd20122829915cda1b1ebda0d3bd63f8
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/su/supersync/package-lock.json   | 5465 +++++++++++++
 pkgs/by-name/su/supersync/package.json        |    9 +
 pkgs/by-name/su/supersync/package.nix         |  163 +
 .../prisma-engines-5.22.0-Cargo.lock          | 6872 +++++++++++++++++
 .../prisma-engines-metrics-0.23.1.patch       |   15 +
 pkgs/by-name/su/supersync/prisma-engines.nix  |   93 +
 6 files changed, 12617 insertions(+)
 create mode 100644 pkgs/by-name/su/supersync/package-lock.json
 create mode 100644 pkgs/by-name/su/supersync/package.json
 create mode 100644 pkgs/by-name/su/supersync/package.nix
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines.nix

[nixlore: this patch is 369749 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/su/supersync/package-lock.json b/pkgs/by-name/su/supersync/package-lock.json
diff --git a/pkgs/by-name/su/supersync/package.json b/pkgs/by-name/su/supersync/package.json
diff --git a/pkgs/by-name/su/supersync/package.nix b/pkgs/by-name/su/supersync/package.nix
diff --git a/pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock b/pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock
diff --git a/pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch b/pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch
diff --git a/pkgs/by-name/su/supersync/prisma-engines.nix b/pkgs/by-name/su/supersync/prisma-engines.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dcf9e90efd20122829915cda1b1ebda0d3bd63f8.patch
