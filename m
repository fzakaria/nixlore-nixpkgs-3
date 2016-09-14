From: "c74d" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nodePackages: Add Babel presets and transforms
Date: Wed, 14 Sep 2016 07:09:26 +0000
Message-ID: <18578.patch.2137afa17015@nixpkgs.nixlore.dev>
In-Reply-To: <18578@nixpkgs.nixlore.dev>
References: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578/commits/2137afa170155ffbf302eba9b2879ce5d737353a
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the NPM packages for the JavaScript transpiler Babel's transform
plugins and presets (sets of transform plugins), as they were listed
in its `README` document last I checked it, to `nodePackages`.

I have tested these packages per nixpkgs manual section 10.1 ("Making
patches").
---
 .../node-packages/node-packages-v4.nix        | 27894 ++++++++++------
 .../node-packages/node-packages-v5.nix        | 23177 +++++++------
 .../node-packages/node-packages.json          |    73 +
 3 files changed, 30484 insertions(+), 20660 deletions(-)

[nixlore: this patch is 2271496 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/2137afa170155ffbf302eba9b2879ce5d737353a.patch
