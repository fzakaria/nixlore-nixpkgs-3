From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: implement dnscrypt-proxy test
Date: Wed, 09 Mar 2016 03:22:30 +0000
Message-ID: <13780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13780
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first attempt at writing a test, feedback/critcism very much welcome.

Seeing as there is actually quite a bit that can go wrong with the dnscrypt-proxy module, I thought a test was in order. Although the test is pretty much as dumb as possible, it has already proven useful to me, by uncovering a mistake in the default config & a mistake in the AppArmor profile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13780
base-commit: dcfca100ec57b0b8a2af5dbaec7e0a41a76253ac
