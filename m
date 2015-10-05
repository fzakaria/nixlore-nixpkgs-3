From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3 can set backgrounds, but is not configured as such
Date: Mon, 05 Oct 2015 17:50:21 +0000
Message-ID: <10242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10242
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome 3 does not have the property bgSupport set to true, so feh will be installed and some NixOS background image will be used, even though Gnome 3 does supports backgrounds as part of Gnome Shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10242
