From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Version updates of a few Perl packages
Date: Wed, 05 Aug 2015 23:27:05 +0000
Message-ID: <9139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9139
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that the existing perl-Perl-Critic wouldn't build so bumped to the latest version, which builds fine. Unfortunately, nox-review wasn't happy since other affected packages also couldn't build (due to reasons unrelated to Perl-Critic). So with these version updates a small part of the Perl packages are in Good Shape™ again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9139
base-commit: 3944e4f980c610848f6b297aef7b12db14abf401
