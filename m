From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add package for Typespeed game
Date: Mon, 09 Jun 2014 05:33:34 +0000
Message-ID: <2876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2876
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged the classic Typespeed typing game for Nix. By default, typespeed stores high score files and such in /var and /etc, which is problematic in Nix. I wrote a rather lengthy patch that creates a ~/.typespeed directory with ~/.typespeed/score and ~/.typespeed/config when typespeed is started.

I wasn't sure how I should add myself as a package maintainer, so I left that out for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2876
base-commit: c2fb8b1364b292dc26949c9a577fc893491a1493
