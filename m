From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git-flow missing runtime dependencies git and getopt
Date: Wed, 03 May 2017 18:22:19 +0000
Message-ID: <25487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25487
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether purely runtime dependencies should be defined or not. Anyway, [gitflow](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/gitflow/default.nix) isn't specifying git and getopt as its propagated build inputs although those packages are required for gitfow to work properly. So should they be added?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25487
