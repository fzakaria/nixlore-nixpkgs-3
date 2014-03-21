From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update Smartcard Utils + Fix Daemon Expression
Date: Fri, 21 Mar 2014 22:56:22 +0000
Message-ID: <1997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1997
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates the ccid driver and pcsclite package as well as fixes the nixos module which implements the daemon service. The pcsc daemon needs to have a blank configuration file or else it throws out errors regarding configuration parsing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1997
base-commit: 584d6969439432fb8ff802ee81dc9b2e4a9e8e55
