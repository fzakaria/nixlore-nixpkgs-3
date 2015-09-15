From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Intercal: a quick fix to find gcc
Date: Tue, 15 Sep 2015 02:52:25 +0000
Message-ID: <9867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9867
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intercal needs gcc to build any executable, and in Nix/NixOS it needs to
be explicitly set in PATH environment variable. So, now ick is
conveniently wrapped.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9867
base-commit: 7fb1c7efcfa34a4af9f5de5fbde9e12d15017a90
