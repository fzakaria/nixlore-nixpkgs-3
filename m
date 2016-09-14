From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] avahi: Let the Avahi vm test wait until avahi is really up.
Date: Wed, 14 Sep 2016 20:24:09 +0000
Message-ID: <18604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18604
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network.target does not imply that avahi is up.

@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18604
base-commit: f4ccd93770ee45429bcc65ef3c4b1032f8988003
