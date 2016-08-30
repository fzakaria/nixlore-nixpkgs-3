From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: do strip, with proper fix
Date: Tue, 30 Aug 2016 21:32:53 +0000
Message-ID: <18132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18132
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a proper fix of the build to work with elf stripping.
- [X] tested executables with ldd on NixOS.

See https://github.com/NixOS/nixpkgs/commit/366c1e88fc811e1ceb03e897d883b7bd765e7627 for some insight on the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18132
base-commit: 986e64280e40edb7b03e40216204e2f7fbe4e396
