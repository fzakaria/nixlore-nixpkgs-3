From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What is the state of idrisPackages.*?
Date: Tue, 23 May 2017 06:43:58 +0000
Message-ID: <26014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26014
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build any of them and thus unable to use `build-idris-package` on a recent checkout of `master`. I can provide the commit hash if useful, though it looks like `pkgs/development/idris-modules/` hasn't changed in a while.

`nix-build` fails, complaining, essentially, that nothing ends up in `$out`.

I've got half a mind to rework the Idris infrastructure to meet my needs, but don't want to duplicate efforts or take the wrong approach.

Please advise.

/cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26014
