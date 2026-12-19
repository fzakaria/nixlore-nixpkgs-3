From: "Hannah" <salvadin2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(help): Update [matrix] room #nix -> #users
Date: Sat, 19 Dec 2026 09:43:59 +0000
Message-ID: <604584.patch.a7681ca4a49c@nixpkgs.nixlore.dev>
In-Reply-To: <604584@nixpkgs.nixlore.dev>
References: <604584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604584/commits/a7681ca4a49cfd6cd633527797af7e022f55f10d
X-GitHub-Login: winnpixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/STALE-BOT.md        | 2 +-
 nixos/doc/manual/preface.md | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/STALE-BOT.md b/.github/STALE-BOT.md
index dff787300d40..1fefcf3f424a 100644
--- a/.github/STALE-BOT.md
+++ b/.github/STALE-BOT.md
@@ -4,7 +4,7 @@
 - Our stale bot will never close an issue or PR.
 - To remove the stale label, just leave a new comment.
 - _How to find the right people to ping?_ &rarr; [`git blame`](https://git-scm.com/docs/git-blame) to the rescue! (or GitHub's history and blame buttons.)
-- You can always ask for help on [our Discourse Forum](https://discourse.nixos.org/), [our Matrix room](https://matrix.to/#/#nix:nixos.org), or on the [#nixos IRC channel](https://web.libera.chat/#nixos).
+- You can always ask for help on [our Discourse Forum](https://discourse.nixos.org/), [our Matrix room](https://matrix.to/#/#users:nixos.org), or on the [#nixos IRC channel](https://web.libera.chat/#nixos).
 
 ## Suggestions for PRs
 
diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
index 80906b663e6e..9557c519ba68 100644
--- a/nixos/doc/manual/preface.md
+++ b/nixos/doc/manual/preface.md
@@ -4,7 +4,7 @@ This manual describes how to install, use and extend NixOS, a Linux distribution
 
 Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nixos.org/nix/manual) and the [Nixpkgs manual](https://nixos.org/nixpkgs/manual).
 
-If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
+If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23users:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
 
 ::: {.note}
 Commands prefixed with `#` have to be run as root.
