From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustUnstable.rustc: 2015-08-09 -> 2016-02-22
Date: Mon, 22 Feb 2016 20:12:57 +0000
Message-ID: <13379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13379
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation from https://github.com/NixOS/nixpkgs/pull/13371

@wizeman despite still building and testing these changes locally (I'll tick the "done" boxes as they finish, rust takes a long time ...) how does this look? How do we go about backporting this to 15.09, which is my ultimate goal? I'd like to do as much of that backporting work as possible for this ticket so I can do it in the future too.
###### Things done:
- [x] Tested via `nix.useChroot`.
- [X] Built on platform(s): linux x86-64.
- [ ] Tested compilation of all pkgs that depend on this change.
- [X] Tested execution of binary products.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13379
base-commit: fbca8ede650cd7612580f463c153ac9db64dacc4
