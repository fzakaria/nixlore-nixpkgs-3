From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Change uses of apparmor to libapparmor (v2.9)
Date: Thu, 19 Mar 2015 14:07:54 +0000
Message-ID: <6897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6897
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe these are the only reverse dependencies of libapparmor (outside of apparmor itself). I have built lxc locally against libapparmor, but not RAppArmor.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6897
base-commit: 5a2fd23b8a32fe22520248f29fee1abb3ad919dc
