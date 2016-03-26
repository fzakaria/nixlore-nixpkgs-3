From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jool: mark broken for kernel versions > 4.3
Date: Sat, 26 Mar 2016 19:25:00 +0000
Message-ID: <14230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14230
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All hydra builds for kernel version >4.3 fail; the build failure indicates changes to the kernel API used by the package.

Ref https://github.com/NixOS/nixpkgs/issues/13559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14230
base-commit: daf787a96df6109e167fbc617810997b8f71b4a2
