From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Sun, 15 Jun 2014 17:48:34 +0000
Message-ID: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increases the closure size from 129 MiB to 546 MiB.

---

Actually, I'm unsure of whether this should be committed or not, so I'm making this PR as a RFC. There are so many plugins (more than I've now enabled) that I'm wondering if the better/more sustainable solution is to tell users to just use lib.overrideDerivation in configuration.nix... Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2951
base-commit: ad477c77ffe1af47f00790aeffc9717f3132c611
