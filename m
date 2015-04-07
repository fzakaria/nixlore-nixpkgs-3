From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guitarix: refactor
Date: Tue, 07 Apr 2015 07:03:18 +0000
Message-ID: <7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7228
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add bluez (bluetooth support)

@astsmtl @cillianderoiste
I also added configure flags so it won't return warnings for faust or zita resampler/convolver and added a flag for native language support.

Faust is a mess and needs to be cleaned up on Nix before support can be added.  It currently for some reason is using a git version instead of a stable release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7228
base-commit: 64c0e6b7fadee4daacda5ed06a653885a5589010
