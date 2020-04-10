From: "albakham" <albakham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some fonts from nerd-fonts are missing
Date: Fri, 10 Apr 2020 22:51:27 +0000
Message-ID: <84947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84947
X-GitHub-Login: albakham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the recent change to the way nerd-fonts are handled (PR https://github.com/NixOS/nixpkgs/pull/84858), a few fonts from nerd-fonts are not downloaded.

**To Reproduce**
Simply install the nerd-fonts, some part of it won't be downloaded such as "InconsolataGo" and "UbuntuMono".

**Expected behavior**
All fonts should be specified in this file : https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/nerdfonts/shas.nix, for now some are missing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84947
