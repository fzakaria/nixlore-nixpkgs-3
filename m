From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 01:11:39 +0000
Message-ID: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is some work cleaning up all-packages.nix. The big and maybe controversial change is adding ```pkgs/top-level/overrides.nix```. This file works similarly to ```pkgs/top-level/aliases.nix``` does. The main difference is that it holds "overrides" that used to be in Nixpkgs. These were put in as convenience for users like aliases. Hopefully will make it easier for someone to implement #12877.

We get rid of >800 lines in all-packages so hopefully this is well received. I'll wait a little bit for feedback but remember that these kind of changes will get outdated fairly quickly (I can always rebase though). This shouldn't change any hashes hopefully.

/cc @oxij

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39515
base-commit: ce929e6a92ea9f32bf618d9f73acec2d4fe4dccf
