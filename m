From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] add fprintd support
Date: Sat, 03 Jan 2015 16:54:38 +0000
Message-ID: <5550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5550
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for fingerprint scanners in NixOS (with a pam module). git version of libfprint has much broader support of scanners, so we can use it as a default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5550
base-commit: 174184ccc1dc888a03a3a583f34344f8f6258421
