From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tlsdate doesn't build on x86_64-darwin
Date: Sat, 28 Feb 2015 08:13:32 +0000
Message-ID: <6600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6600
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tlsdate [fails](http://hydra.nixos.org/build/19975753) to build on x86_64-darwin. As I've no darwin system do make it work, I've to remove it from the supported platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6600
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
