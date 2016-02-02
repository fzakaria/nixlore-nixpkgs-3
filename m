From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: Let the kernel build system strip modules
Date: Tue, 02 Feb 2016 20:53:06 +0000
Message-ID: <12778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12778
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 48f51f118506 we let the kernel build system compress the
modules, which makes the original strip expression not work. Let the
kernel build system strip them as well so they get stripped.

cc @edolstra. Also something should be done wrt. `module_init_tools`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12778
base-commit: 133ad6d7221b1f0ba8dd994eb2c2b9724f9e7d05
