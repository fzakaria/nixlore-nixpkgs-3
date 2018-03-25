From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Make Nixpkgs docs less frustrating to hack on
Date: Sun, 25 Mar 2018 02:13:07 +0000
Message-ID: <37749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37749
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Editing the docs is frustrating!

try it: nix-shell in the doc dir, break the XML, and run `xmloscopy --docbook5 manual.xml manual-full.xml`.

cc @zimbatm @domenkozar @garbas @Mic92 @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37749
base-commit: 8cbf295b6c1d33fded6a78c7665f980bc2bb72d4
