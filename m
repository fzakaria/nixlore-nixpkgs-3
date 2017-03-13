From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libs: make splitString also split last separator
Date: Mon, 13 Mar 2017 17:26:28 +0000
Message-ID: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix https://github.com/NixOS/nixpkgs/issues/23681.

I have tested using nix-repl, not tested every file using it as hydra should be able to do it better than me.

Hope that helps!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23851
base-commit: 8bfa9f528c88243578246798c7c2ddde045e0de0
