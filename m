From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayland: 1.6.0 -> 1.7.0 & add optionals
Date: Thu, 19 Feb 2015 02:30:13 +0000
Message-ID: <6446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6446
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All none essential dependencies are now optionals, with exception
to wayland-scanner which if not enabled causes wayland to fail to build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6446
base-commit: 524e815af1a1e58aff23aa0f6d6af274f22a5937
