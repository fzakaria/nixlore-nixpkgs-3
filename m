From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apacheHttpd: fix build on darwin
Date: Sat, 15 Jun 2013 12:00:25 +0000
Message-ID: <633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/633
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove the gcc_s library from NIX_LDFLAGS (not available on darwin)

Fixes issue in this build: http://hydra.nixos.org/build/5158596

---
GitHub: https://github.com/NixOS/nixpkgs/pull/633
base-commit: ccda14879efd818b17a0b85bb0c3a512c1ebf84d
