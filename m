From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: drop tomcat connector test
Date: Sat, 20 Jul 2019 19:49:07 +0000
Message-ID: <65190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65190
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The httpd subservice was dropped in #64052.

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/pull/64052#issuecomment-513482669

###### Things done

 - ☑️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
 - ☑️ Evaluated to completion using the hydra evaluator
 - ☑️ Ensured that relevant documentation is up to date
 - ☑️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65190
base-commit: 8f99ec0784f0d6686ad046aea509488c42acd02f
