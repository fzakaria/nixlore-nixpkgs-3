From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compress-man-pages: skip compressed man pages
Date: Wed, 22 Feb 2017 20:41:02 +0000
Message-ID: <23087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of bash 4.4 the semantics GLOBIGNORE changed.
This resulted in already compressed man pages to be compressed twice.

Work in progress, because I first need my number crunching machine to test this.
Currently it has only passed by eyeballs test.
fixes #21777

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23087
base-commit: 753c18edce556768853fd495816b1c0e7bdfda66
