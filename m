From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sun, 10 May 2020 04:32:42 +0000
Message-ID: <87314.c626272081@nixpkgs.nixlore.dev>
In-Reply-To: <87314@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#issuecomment-626272081
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note you'll have to manually trigger the builds for the derivations that use `buildBazelPackage` to make sure they all build correctly.
