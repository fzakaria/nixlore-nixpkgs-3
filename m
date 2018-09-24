From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse: 0.33.3.1 -> 0.33.5
Date: Mon, 24 Sep 2018 15:01:33 +0000
Message-ID: <47273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47273
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade matrix-synapse to the latest version,
adding a new required dependency (treq)

* [x] Builds on NixOS 18.03
* [x] Runs

It would be nice to back-port this to `release-18.09` too if possible.

CC package maintainers: @Ralith @roblabla @Ekleog

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47273
base-commit: f9c4a74b73bedd619077cc40f63bf6b33e0406c3
