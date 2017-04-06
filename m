From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: 5.5.1 -> 5.5.2
Date: Thu, 06 Apr 2017 12:59:17 +0000
Message-ID: <24677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24677
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://wiki.strongswan.org/versions/64

`nix-build -A strongswan` successfully builds the package.

It would be great if this minor release can also be cherry-picked on `release-17.03`. Note that this also fixes a security vulnerability.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24677
base-commit: 5861ba39a3fc54605cb65006b725d9b45f8832b0
