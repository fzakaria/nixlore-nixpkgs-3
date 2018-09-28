From: "Christian Rackerseder" <git@echooff.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages_8_x: add http-server
Date: Fri, 28 Sep 2018 21:12:01 +0000
Message-ID: <47499.patch.189d534d2b81@nixpkgs.nixlore.dev>
In-Reply-To: <47499@nixpkgs.nixlore.dev>
References: <47499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47499/commits/189d534d2b818adc5b6645f21206396d6aa706b7
X-GitHub-Login: screendriver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.nix       |   53 +-
 .../node-packages/node-packages-v6.nix        |   53 +-
 .../node-packages/node-packages-v8.json       |    1 +
 .../node-packages/node-packages-v8.nix        | 7593 +++++++++++------
 4 files changed, 4952 insertions(+), 2748 deletions(-)

[nixlore: this patch is 596351 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/189d534d2b818adc5b6645f21206396d6aa706b7.patch
