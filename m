From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add security.firejail
Date: Wed, 20 Aug 2014 14:55:01 +0000
Message-ID: <3692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3692
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firejail requires a setuid wrapper to permit use by non-privileged users.
This patch adds a module whose sole purpose is to install such a wrapper.

This fixes #3691 though I am uncertain whether it is actually the correct thing to do
in these cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3692
base-commit: 77437983a20c2ffb24796fa5f2272307b767a724
