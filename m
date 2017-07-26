From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git's diff-highlight script disappeared (perl)
Date: Wed, 26 Jul 2017 23:10:32 +0000
Message-ID: <27671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27671
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on `nixos-unstable`, and while I am of course glad that the
channel has now updated, the update appears to have caused the Git
`contrib` script `diff-highlight`, previously found at
`${pkgs.git}/share/git/contrib/diff-highlight/diff-highlight`, to
disappear.

There is a `diff-highlight.perl` in the same directory, which might
work, but it's not executable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27671
