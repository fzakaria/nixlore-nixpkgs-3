From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: link againest libudev for linux, fix #2731
Date: Wed, 28 May 2014 15:34:02 +0000
Message-ID: <2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2784
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, I tested it with openra (intel card).
@iElectric, this should work for all packages using OpenGL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2784
base-commit: 0e400be1ecc9eb08911ad6d2e348f28a698516c7
