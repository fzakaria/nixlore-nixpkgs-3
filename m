From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio: wrong path fallout from multiple outputs
Date: Thu, 28 Apr 2016 11:00:44 +0000
Message-ID: <15049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15049
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't tested admittedly, but ShouldJustWork(tm).

needs .out appended to package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15049
base-commit: 52b64cedec801770287eb0fa42263732bf2ab562
