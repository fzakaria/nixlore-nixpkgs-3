From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccache: create symlinks to gcc utils in ccache-links bin directory
Date: Wed, 29 Jul 2015 09:11:50 +0000
Message-ID: <9039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9039
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using ccache some compiler utils are missing. For example, build of `spl` requires `cpp`. This patch makes symlinks in `ccache-links/bin` folder for every compiler binary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9039
base-commit: 5945655fd6fecaff19df5ad9f8946d2b764809c7
