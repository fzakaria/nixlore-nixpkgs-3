From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Fri, 09 Jan 2015 19:28:00 +0000
Message-ID: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from the darwin-stdenv branch and should be the minimum changes required to make our stdenv usable with the unified cc-wrapper.

/cc @shlevy @jwiegley @joelteon @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5676
base-commit: e38c351f2b06f866537a3d584d1f9b95bdf25a0e
