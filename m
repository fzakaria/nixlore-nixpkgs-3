From: "Centzilius" <Centzilius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [gdm] LDAP authentication does not work
Date: Mon, 23 Oct 2017 22:06:20 +0000
Message-ID: <30743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30743
X-GitHub-Login: Centzilius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
GDM does not support LDAP authentication (login via shell works fine)

### Steps to reproduce
1. Configure your system to use LDAP for authentication
2. Try to login in gdm

## Technical details

* System: 17.09.1743.cee47cef45 (Hummingbird)
* Nix version: 1.11.15
* Nixpkgs version: 17.09.1743.cee47cef45
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30743
