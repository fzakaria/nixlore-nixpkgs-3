From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: top-level: evaluate assertions before warnings
Date: Mon, 24 Sep 2018 19:48:52 +0000
Message-ID: <47293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47293
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A bug found while investigating https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424090294.

###### Things done

- [X] Noop, only changes evaluation order.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47293
base-commit: 0a8bbcbac595ee31e2f60ff32d279889025549a3
