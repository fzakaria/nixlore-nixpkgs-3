From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] linux/stdenv: Fixups to accomodate boostrap-tools changes and ssl in fetchurl
Date: Sun, 31 May 2015 02:38:56 +0000
Message-ID: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the second patchset for #8081. This adds support for the new boostrap-tools changes and also adds ssl verification support into fetchurl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8082
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
