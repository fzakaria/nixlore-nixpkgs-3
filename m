From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/tests: move kernel-params & sysctl test to misc
Date: Sat, 16 Sep 2017 10:01:11 +0000
Message-ID: <29462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29462
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I believe this gives basically the same coverage as before (now also exercising mutable sysctl) while avoiding the fairly expensive vm runs.

cc @NeQuissimus @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29462
base-commit: 03fa6965ad7738bec6bb606deebf3a337f6ab291
