From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use `dump-emacs' in emacsWithPackages wrapper
Date: Mon, 30 Apr 2018 23:36:33 +0000
Message-ID: <39775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39775
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by this comment on Reddit, https://www.reddit.com/r/emacs/comments/8ew9pu/looking_for_really_unorthodox_emacsd/dxyq1ot/, I think it might be useful to run ```dump-emacs``` inside the Emacs wrapper. We already byte compile everything in site-packages, but ```dump-emacs``` means that we can compile everything entirely into the ```$out/bin/emacs``` binary. Need to research how much performance benefit this actually gives but according to some random posts it could be huge.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39775
