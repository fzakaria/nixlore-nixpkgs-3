From: "Matthew Piziak" <matthew.piziak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: regenerate
Date: Fri, 10 May 2019 21:32:24 +0000
Message-ID: <61254.patch.7c3eb7359936@nixpkgs.nixlore.dev>
In-Reply-To: <61254@nixpkgs.nixlore.dev>
References: <61254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61254/commits/7c3eb73599365dcbacb363b41188722c6a4a2377
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.nix       | 7029 +++++++++++++----
 .../node-packages/node-packages-v8.nix        |  130 +-
 2 files changed, 5561 insertions(+), 1598 deletions(-)

[nixlore: this patch is 496048 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7c3eb73599365dcbacb363b41188722c6a4a2377.patch
