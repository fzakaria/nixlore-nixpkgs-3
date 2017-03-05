From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapFirefox: fix default browser update
Date: Sun, 05 Mar 2017 13:22:29 +0000
Message-ID: <23514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23514
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set MOZ_APP_LAUNCHER so firefox recognises itself across versions.
Removed the unnecessary libtrick cruft.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23514
base-commit: 35a65a670473ed6d0db34e2f68aaa1b28f44bd83
