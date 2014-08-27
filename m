From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell: hakyll, github, dns updates (fixes hakyll)
Date: Wed, 27 Aug 2014 11:20:38 +0000
Message-ID: <3810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3810
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure about Hakyll on Darwin here as we need ‘rev’ from `utillinux` but I didn't see anything `assert`ing that package is Linux-only. Worst case scenario we can `doCheck = false` on Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3810
base-commit: ac90177cb1f793c7f05b7c3fb33f0bc08bb1334f
