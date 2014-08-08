From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added gmock (Google Mock) package to complement gtest package.
Date: Fri, 08 Aug 2014 17:19:11 +0000
Message-ID: <3496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3496
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to use gmock and gtest together in a project, so I more or less copied the gtest package into a gmock package.

Another thing to do might be to rewrite the synergy package to use this gmock package, as it downloads gmock itself. But for now here's a standalone gmock package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3496
base-commit: 629f7d055a8ec6815400affbfdd0a9f3384b0e2a
