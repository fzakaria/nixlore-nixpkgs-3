From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gazebo7: Fix gazebo-config.cmake output file
Date: Tue, 27 Sep 2016 08:32:01 +0000
Message-ID: <19004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19004
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #18978. This issue did not affected gazebo itself, but packages depending on it (none of those in nixpkgs right now)

Thanks to: @Mic92 
cc: @pxc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19004
base-commit: 98a9d815e05dd56aba0f9040d96092335cd90444
