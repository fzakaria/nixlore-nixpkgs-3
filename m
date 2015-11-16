From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p cargo --command "cargo help" does not work
Date: Mon, 16 Nov 2015 13:24:36 +0000
Message-ID: <11053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11053
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per the title, running 'nix-shell -p cargo --command "cargo help"' fails with "Could not execute process `rustc -vV` (never executed)". There seems to be an unaccounted for runtime dependency of cargo on rustc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11053
