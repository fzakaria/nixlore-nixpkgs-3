From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audit-tmpdir should work on Darwin
Date: Wed, 23 Jan 2019 21:11:50 +0000
Message-ID: <54515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54515
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Darwin has RPATHs too. We should have some protection against references to the tmpdir! Right now the audit-tmpdir script is specific to patchelf.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54515
