From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add ladspa-sdk, move ladspaH
Date: Wed, 13 May 2015 14:39:01 +0000
Message-ID: <7832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7832
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ladspaH is part of ladspa-sdk, not ladspaPlugins.

ladspaPlugins is conventionally called swh-plugins, but changing that would brake backwards compatibility.
Maybe we should have both, "linked" via all-packages.nix?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7832
base-commit: 6516cc48c7082700905d23ab32b28a872fdbfa58
