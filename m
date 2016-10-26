From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Opensmtpd module refactorings
Date: Wed, 26 Oct 2016 01:08:27 +0000
Message-ID: <19874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19874
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/f24ffc4919ed2cab8e49a85ff038a09c069aa2ca might be controversial, but I think it makes sense to turn invalid states into build errors rather than run-time errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19874
base-commit: d333ec501d37077d326f8912ad6a3e1905a78a15
