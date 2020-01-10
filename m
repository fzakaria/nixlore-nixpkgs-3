From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix paperless, python.pkgs.django_extensions
Date: Fri, 10 Jan 2020 21:05:43 +0000
Message-ID: <77470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77470
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python.pkgs.django_extensions` is a dependency of `paperless` and `python3Packages.hyperkitty`, which is still broken for other reasons.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77470
base-commit: ae9eac6698369774e383d7bb243aeea123fb589c
