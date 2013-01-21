From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Wget did not build on OS X - now it does
Date: Mon, 21 Jan 2013 03:31:20 +0000
Message-ID: <272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change a lot of Perl packages because CPAN did no longer mirror these old versions, and disable tests for gnutls and nettle. Now wget builds on my OS X 10.7 box.

This should fix #103?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272
base-commit: 9c2bc27eb2ccded853aabd1382fd912df4b5e4ef
