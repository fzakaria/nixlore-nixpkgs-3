From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Gettext.sh
Date: Wed, 17 Feb 2016 14:42:10 +0000
Message-ID: <13072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13072
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#13053 exposed even more impurity that this PR fixes.

This fixes issues like:

```
/nix/store/05fbja9p8wcdw36l7754wpvg9biiwm7v-git-2.7.0/libexec/git-core/git-rebase: line 62: gettext: command not found
/nix/store/05fbja9p8wcdw36l7754wpvg9biiwm7v-git-2.7.0/libexec/git-core/git-rebase: line 569: gettext: command not found
```

I also included an upgrade to gettext since it does a mass-rebuild

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13072
base-commit: 57b3ad896222abe307c5e20f4dfd7245db6bdb4d
