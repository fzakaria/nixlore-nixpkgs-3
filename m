From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: 5.5.2 -> 5.5.3
Date: Fri, 02 Jun 2017 12:05:11 +0000
Message-ID: <26324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26324
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strongswan-5.5.3 changelog: https://wiki.strongswan.org/versions/65

I tested it on my own VPN.

Since this fixes a DoS vulnerability it would be great if this can be cherry-picked on `release-17.03` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26324
base-commit: a087081ebb1f5b3943b2ebd94e14e6d1ef221428
