From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: fix hardening flags check
Date: Fri, 01 Sep 2017 00:51:08 +0000
Message-ID: <28806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28806
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- allow "all" in hardeningDisable
- fix busybox flags
- print detailed error message

Discussed at https://github.com/NixOS/nixpkgs/pull/28555#issuecomment-326413032

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28806
base-commit: 46d6fecf787a5f9b05e1edfc1952bcbd9ec6fc7a
