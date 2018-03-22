From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [WIP] selected misc fixes on path to building darwin packages from linux
Date: Thu, 22 Mar 2018 02:55:02 +0000
Message-ID: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes commits previously submitted as #34503.

Current nixpkgs has a problem when targeting darwin from linux that causes infinite recursion,
which this does not address.  I started working on that but the effort stalled and so I'm sharing these fixes in case they're useful to folks :).

This isn't really a PR, but I find sharing a small range of commits is much friendlier as a PR than if I just linked to the branch in a comment somewhere.  Anyway I'll probably close this in a bit.  GLHF!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37606
base-commit: f83cbf20292cfde64e2df49bf0bd84338749c49e
