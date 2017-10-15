From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser cannot install extension via browser
Date: Sun, 15 Oct 2017 16:57:13 +0000
Message-ID: <30443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30443
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The latest tor-browser-bundle-bin implements and extensible mechanism that allows adding extensions via nix.
The current implementation replaces the `extensions` folder in the user's profile directory with a symlink to a `/nix/store` path.
The extensible mechanism comes at a cost of disallowing installation of extensions through the browser, the most common use-case.

Is there any possibility for a middle ground?
I'd like to still be able to install addons through the browser.

### Steps to reproduce
Launch tor-browser
Open add-ons menu
Search and try to install any extension

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30443
