From: "Pamelloes" <Pamelloes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix trollius buildon sandboxed pure darwin
Date: Sun, 06 Dec 2015 18:34:12 +0000
Message-ID: <11508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11508
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped six tests that fail because of sandbox restrictions (namely the three variants of test_read_pty_output and test_write_pty).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11508
base-commit: 59c130a690df226acba9862a268f76926838df6f
