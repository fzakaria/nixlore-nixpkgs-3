From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib-networking: build .so on macOS
Date: Mon, 03 Dec 2018 05:29:28 +0000
Message-ID: <51429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51429
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GIO needs modules to be named .so. This patch does that for us. Should
be included in the next release.

Fixes #41071

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51429
base-commit: 3008c2a6204c602842a777b3bda5e44f38b0f44d
