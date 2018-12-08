From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monero compiled without hidapi breaks ledger nano s connection
Date: Sat, 08 Dec 2018 12:36:43 +0000
Message-ID: <51726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51726
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ledger nano s cannot connect to monero wallet due to missing hidapi lib

### Steps to reproduce

lots of debug info and eventual solution here:

https://www.reddit.com/r/Monero/comments/a3jxin/nixos_cant_connect_ledger_nano_s_to_monero_cligui/ebaavc4/?context=3

## Technical details

see link above, solution is to add `-p hidapi` when compiling monero

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51726
