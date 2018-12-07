From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uwsgi: fix build when withSystemd = false
Date: Fri, 07 Dec 2018 12:26:07 +0000
Message-ID: <51655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51655
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing -lsystemd unconditionally breaks the build when withSystemd = false.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51655
base-commit: e1b7493cfedba7e715070faa64b77c39d0cf4bff
