From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CUPS system wide client side remote printing.
Date: Sun, 15 Jun 2014 18:11:39 +0000
Message-ID: <2952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2952
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using lpr, lpq and so forth gets redirected to a remote printserver.

For those that might think that you cannot use NixOS as a print server, or use it in conjunction with a print server; you can already(in nixpkgs CUPS) relay print commands by editing your user ~/.cups/client.conf. This PR enables it for all local printing..

This has been tested and confirmed working. This change is also forwards and backwards compatible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2952
base-commit: 908bd664075a75423d7d67a4fed6712e04a32ea2
