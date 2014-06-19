From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Nixpkgs manual: update the section on license attributes to use lib.lice...
Date: Thu, 19 Jun 2014 20:53:11 +0000
Message-ID: <3022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3022
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...nses

The nix-env query example which previously used --meta --xml has been
changed to use --json so that the license metadata is included, see
NixOS/nix#288 . Catch-all licenses have also been added to
lib/licenses.nix since they may still be useful.

See also: #2999

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3022
base-commit: ca545ac8ecf4f4a7b93e70244f4b01779f117598
