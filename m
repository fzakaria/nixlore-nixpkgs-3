From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: 5.5.3 -> 5.6.0
Date: Tue, 22 Aug 2017 22:23:35 +0000
Message-ID: <28485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28485
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://wiki.strongswan.org/versions/66

The new version works correctly on our company VPN.

This contains a fix for a DoS vulnerability so we should probably cherry-pick this on `release-17.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28485
base-commit: f1514a5876ef78d45fda94121985f2150abe0774
