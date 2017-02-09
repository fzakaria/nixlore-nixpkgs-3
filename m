From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: Hack around Nix's --arg logic not handling unnamed params
Date: Thu, 09 Feb 2017 16:23:28 +0000
Message-ID: <22592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22592
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/commit/8cd4c31d6b8c6432986edf0ec5d00d2fe1c12854#commitcomment-20815520

###### Things done

`nix-instantiate` locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22592
base-commit: 4d18d3bd879d599ff8b98152cb02633de0210977
