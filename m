From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/containers: add unprivileged option"
Date: Fri, 23 Aug 2019 06:24:39 +0000
Message-ID: <67325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67325
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#67130.

Given we are dependent on the return code for NixOps tests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67325
base-commit: 611fbf7206aa86dc595befb90f395a37ed6a0336
