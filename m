From: "miltador" <miltador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains IDEs are put under wrong scope
Date: Wed, 29 Mar 2017 21:21:55 +0000
Message-ID: <24453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24453
X-GitHub-Login: miltador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
JetBrains IDEs are currently at `pkgs/applications/editors/idea` which is kind of confusing because the packages here aren't all under `IDEA` name.
For example WebStorm, PhpStorm, PyCharm and so on - these are properties of JetBrains.
Therefore I think it will be good to move all them under `pkgs/applications/editors/jetbrains` and rename `makeIdeaProduct` to `makeJetBrainsProduct`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24453
