From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rapidjson: backport fix for CVE-2026-151564
Date: Sat, 19 Dec 2026 09:39:03 +0000
Message-ID: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix for [CVE-2026-151564](https://www.cve.org/CVERecord?id=CVE-2026-151564) on 64-bit targets. Built and tested on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604580
base-commit: 4f9a790779d822eb34c673eadbff311a6c02bb07
