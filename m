From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-channel-branches: fix to work with posix /bin/sh
Date: Wed, 18 Feb 2015 01:24:04 +0000
Message-ID: <6413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6413
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should now work equally well with bash (as on NixOS) and dash (on
various other distributions).

The only truly required change was on line 10: "function" is a
superfluous keyword that's not present in posix sh.

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/6413)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6413
base-commit: 695136db1c2af6103400b4f76522da36745247d5
