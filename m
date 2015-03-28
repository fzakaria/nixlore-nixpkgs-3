From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: condition sysctl.kptr_restrict on features.grsecurity
Date: Sat, 28 Mar 2015 23:38:19 +0000
Message-ID: <7058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7058
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for this is that the grsecurity module doesn't quite fit my needs and I wanted to use a grsec enabled kernel without it. I could use mkForce in my configuration.nix to achieve the same result, but this seems to me like a generally sensible change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7058
base-commit: aed1895643345291e1a06868434aeef3ef2e34b4
