From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino-core: bump version from 1.0.2 to 1.0.6
Date: Fri, 10 Oct 2014 06:09:31 +0000
Message-ID: <4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4449
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace fetchurl with fetchgit because googlecode is unmaintained
- remove unnecessary phases
- change license and maintainers
- tested with a few sketches and inotool

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4449
base-commit: 9701d58e28c0b38c11b2d19119e0b669852f3783
