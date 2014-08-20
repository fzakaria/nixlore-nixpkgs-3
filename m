From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] new package: cmst - qt gui for connman
Date: Wed, 20 Aug 2014 18:50:56 +0000
Message-ID: <3694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3694
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make network manager in gnome3 as default option, so it can be disabled normally when using `networking.connman.enable = true;`
- new package: graphical (qt) user interface - cmst for managing connman, the most configurable UI I could find at this time

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3694
base-commit: 075c1d4f154fa00734411c0148562971cb754f35
