From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird: disable PaX mprotect() hardening
Date: Thu, 13 Oct 2016 13:33:47 +0000
Message-ID: <19515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19515
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, thunderbird crashes at startup due to a PaX mprotect()
violation.

Fixes https://github.com/NixOS/nixpkgs/issues/19403

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19515
base-commit: c719a4c434743c0e5c14bb7b44e0611aba40cd67
