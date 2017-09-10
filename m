From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] synergy: Run as user, add crypto support
Date: Sun, 10 Sep 2017 20:56:05 +0000
Message-ID: <29220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sending keystrokes over the network unencrypted makes me sad.

Details on setting up x509 certs are at https://github.com/symless/synergy/wiki/Security#Generating_Certificate_and_Fingerprint

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29220
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
