From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CONTRIBUTING.md: add some advice about testing (including tarball evaluation)
Date: Sun, 05 Jul 2015 09:24:17 +0000
Message-ID: <8645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8645
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we know, adding a package that builds fine on NixOS may still break tarball evaluation. There are a few ways to check: building `tarball` job from `release.nix`, running `./maintainers/scripts/test-eval-release.sh` etc. I think we may want to mention one of this checks in `CONTRIBUTING.md`. I am not sure which one is the best recommendation. 

Also, in the `Write in comment if you have tested your patch.` part it might be useful to ask specifically to mention dependent packages tested after the update (if any). Such a question could encourage some people to go and test a few reverse dependencies if they have a fast build machine available.

I am not sure about details in either case, so I am not doing a PR (yet?) but asking for opinions in an issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8645
