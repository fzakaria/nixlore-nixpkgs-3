From: "nima" <113363856+nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersync: init at 20.4.0
Date: Thu, 24 Dec 2026 13:47:28 +0000
Message-ID: <606922.patch.f947caec7b0d@nixpkgs.nixlore.dev>
In-Reply-To: <606922@nixpkgs.nixlore.dev>
References: <606922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606922/commits/f947caec7b0d356f5d2d12418002f2f35d4592c1
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/su/supersync/package-lock.json   | 5465 +++++++++++++
 pkgs/by-name/su/supersync/package.json        |    9 +
 pkgs/by-name/su/supersync/package.nix         |  161 +
 .../prisma-engines-5.22.0-Cargo.lock          | 6872 +++++++++++++++++
 .../prisma-engines-metrics-0.23.1.patch       |   15 +
 pkgs/by-name/su/supersync/prisma-engines.nix  |   93 +
 6 files changed, 12615 insertions(+)
 create mode 100644 pkgs/by-name/su/supersync/package-lock.json
 create mode 100644 pkgs/by-name/su/supersync/package.json
 create mode 100644 pkgs/by-name/su/supersync/package.nix
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch
 create mode 100644 pkgs/by-name/su/supersync/prisma-engines.nix

[nixlore: this patch is 369671 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/su/supersync/package-lock.json b/pkgs/by-name/su/supersync/package-lock.json
diff --git a/pkgs/by-name/su/supersync/package.json b/pkgs/by-name/su/supersync/package.json
diff --git a/pkgs/by-name/su/supersync/package.nix b/pkgs/by-name/su/supersync/package.nix
diff --git a/pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock b/pkgs/by-name/su/supersync/prisma-engines-5.22.0-Cargo.lock
diff --git a/pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch b/pkgs/by-name/su/supersync/prisma-engines-metrics-0.23.1.patch
diff --git a/pkgs/by-name/su/supersync/prisma-engines.nix b/pkgs/by-name/su/supersync/prisma-engines.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f947caec7b0d356f5d2d12418002f2f35d4592c1.patch
