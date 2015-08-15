From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-fedora: 0.3.33 -> 0.4.0
Date: Sat, 15 Aug 2015 10:22:50 +0000
Message-ID: <9260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9260
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current version is broken since since
http://hydra.nixos.org/build/23735389

Update to 0.4.0.
Still broken.

I set the `broken = true`  and `disabled = true` flag, because other PR's now fail because of this broken package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9260
base-commit: 7dbc01792e15b07e82cbd0485dbafd5a83330a70
