From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix dropbox cli
Date: Sun, 16 Jun 2013 21:41:02 +0000
Message-ID: <637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/637
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox doesn't version the CLI. This broke the download. This patch
also fixes the `dropbox-cli start' command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/637
base-commit: ccda14879efd818b17a0b85bb0c3a512c1ebf84d
