From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aria2: update to version 1.17.1 and add sqlite support
Date: Thu, 04 Jul 2013 14:48:11 +0000
Message-ID: <716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/716
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also add missing pkgconfig dependency, so that the buildInputs zlib,
openssl, and sqlite are properly found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/716
base-commit: 70a437e4a770fb6b646958a10d0e69bd545ec113
