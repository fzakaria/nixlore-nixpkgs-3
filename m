From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coreclr: disable i686 build
Date: Wed, 22 Jul 2015 07:17:15 +0000
Message-ID: <8939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8939
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra build [1](https://hydra.nixos.org/build/23871656) fails with

  error: Detected non x86_64 target processor.  Not supported!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8939
base-commit: 419b15a21538f7e53e394cf44181bbd4d0881116
