From: "c74d" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nodePackages.babel-cli: init at 6.14.0
Date: Wed, 14 Sep 2016 07:09:23 +0000
Message-ID: <18578.patch.64ddc5a6c9f2@nixpkgs.nixlore.dev>
In-Reply-To: <18578@nixpkgs.nixlore.dev>
References: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578/commits/64ddc5a6c9f23dd719a0fe5f04f1ace9940d7565
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the NPM package `babel-cli`, at version 6.14.0, as
`nodePackages.babel-cli`. I have tested this package per nixpkgs
manual section 10.1 ("Making patches").
---
 .../node-packages/node-packages-v4.nix        | 21885 ++++++++--------
 .../node-packages/node-packages-v5.nix        | 10401 ++++----
 .../node-packages/node-packages.json          |     1 +
 3 files changed, 16970 insertions(+), 15317 deletions(-)

[nixlore: this patch is 1463260 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/64ddc5a6c9f23dd719a0fe5f04f1ace9940d7565.patch
