From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustcMaster: Fix test_override_env and enable tests
Date: Tue, 30 Sep 2014 23:50:46 +0000
Message-ID: <4339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4339
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to disable parallel building due to rust-lang/rust#16305.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4339
base-commit: 57b292fb1b520db199a9edfe234797ce8d26874c
