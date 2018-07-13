From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "bazel: fix darwin build on hydra"
Date: Fri, 13 Jul 2018 12:14:44 +0000
Message-ID: <43479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43479
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#42832

We shouldn’t add hundreds of lines of copied and slightly changed source files to our package definitions. This needs to be reworked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43479
base-commit: e32023d4f185361bbbad0313668aebd13ce63d36
