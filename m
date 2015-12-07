From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] partclone: fix sha256 and buildInputs
Date: Mon, 07 Dec 2015 15:22:13 +0000
Message-ID: <11526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11526
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally built against nixpkgs-unstable and then rebased onto master. I've also double checked that the contents of the old and new archives is identical. The project didn't build without automake and autoconf so I added those in as well.

This should fix https://hydra.nixos.org/build/28627511

cc @MarcWeber @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11526
base-commit: 9a350d5f1e1b3f983ef5adf420d56d08983be9ed
