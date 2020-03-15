From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tribler: missing desktop icons
Date: Sun, 15 Mar 2020 17:59:08 +0000
Message-ID: <82671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82671
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tribler does not have any desktop icons, and does not show up in any menus.

There is a desktop file in `/nix/store/*tribler-4.4.4/Tribler/Main/Build/Ubuntu/tribler.desktop` 
But it's not being included by the desktop environment.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.tribler
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82671
