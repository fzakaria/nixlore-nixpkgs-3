From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix xf86vmware fix
Date: Sat, 02 Mar 2013 00:27:04 +0000
Message-ID: <351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved xf86vmware fix into the overrides.nix file and not in the
generated default.nix.

In my last [pull request](https://github.com/NixOS/nixpkgs/pull/338) I put the vmware fix in to a generated file.  This pull request puts the fix in the associated overrides file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351
base-commit: 089fd0a76912b554fa83710442645060706417c9
