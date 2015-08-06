From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perl-Module-Build: 0.4005 -> 0.4214
Date: Thu, 06 Aug 2015 21:37:24 +0000
Message-ID: <9147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9147
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `Module::Build` to the latest version, the previous version was from April 2013 and prevents some upgrades of other Perl packages that depends on version 0.42 or later. The `inc::latest` module used to be a part of `Module::Build` but is now a separate package, thus it is also added.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9147
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
