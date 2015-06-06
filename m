From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added zopfli package
Date: Sat, 06 Jun 2015 15:50:17 +0000
Message-ID: <8199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8199
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zopfli is a compression library and command-line tool to perform very good, but slow, deflate or zlib compression. Since 1.0.0 does not yet have make rules to create a shared library, this patch only includes the command-line tool.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8199
base-commit: 433a8d766edfab966827f21ae110bd38495c4f3e
