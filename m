From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: fix build and disable profiling by default
Date: Tue, 03 Sep 2019 13:44:06 +0000
Message-ID: <68009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68009
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates ghcjs so it builds, but profiling is currently broken, https://github.com/ghcjs/ghcjs/issues/759

cc @peti @basvandijk  @ElvishJerricco  @vaibhavsagar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68009
base-commit: f142e55ede911595e050612dbde1024a1d94e2dd
