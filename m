From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libva-intel-driver: refactor
Date: Tue, 05 May 2015 14:17:45 +0000
Message-ID: <7704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7704
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanup patching shebangs
Add `nativeBuildInputs`
Explicitly enable flags (don't rely on auto detection unless necessary)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7704
base-commit: 63286c7d799e1883a36a588524f0134ef6aa99b8
