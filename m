From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Libressl 2.3 patches
Date: Sun, 13 Dec 2015 12:35:15 +0000
Message-ID: <11674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11674
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches fix building some software with libressl 2.3 which removed some obsolete features from libssl (SSLv3, sha0, ...):
- ruby
- bind
- qt4
- qt5
- qca2
- wpa_supplicant
- socat
- w3m

All patches don't change anything for users using old openssl versions.

hydra builds using libressl 2.3 at https://hydra.mayflower.de/project/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11674
base-commit: 77affc495f514ac81343c10c92340c64ba6a3437
