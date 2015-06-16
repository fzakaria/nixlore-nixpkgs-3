From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.desktopManager.default ignored
Date: Tue, 16 Jun 2015 06:12:25 +0000
Message-ID: <8352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8352
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration
`services.xserver.desktopManager.default = "xfce";`
in `configuration.nix` has no effect.

(I expect that when I log in xfce is loaded, instead kde is loaded.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8352
