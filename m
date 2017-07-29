From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Channels i686: build nixos-unstable-small with tests but not nixpkgs-unstable-(small)
Date: Sat, 29 Jul 2017 07:21:39 +0000
Message-ID: <27731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27731
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR modifies three channels:

- nixos-unstable-small will provide binaries for i686. Failing tests
will also be blockers.
- nixpkgs-unstable(-small) no longer provides binaries for i686.

These changes will also have effect on 17.09 stable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27731
base-commit: 321438d786bb00009f1fdea349eaac4c799c9257
