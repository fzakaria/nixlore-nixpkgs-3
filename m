From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] pythonPackages.mkl-service: 2.1.0 -> 2.3.0
Date: Tue, 24 Mar 2020 01:26:09 +0000
Message-ID: <83256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83256
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports https://github.com/NixOS/nixpkgs/pull/83172

Simple python module with no reverse dependencies, and newer version adds some
AVX-512 support that'd be good to have on 20.03.

(cherry picked from commit bd42541989bdf62428c7551c07a2cf04e1c05baa)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83256
base-commit: 017f050351e6a65fc93c9a1a716678b41ce3ecb6
