From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Sat, 16 Jul 2016 20:13:31 +0000
Message-ID: <17015.c233148828@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-233148828
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `sed` replacement got too much:
```
debug 1 "WARN: disk is larger than 2TB. additional space will go unu/nix/store/r3m6xxf11rr65pyvfjslvj8lawpxjwi0-gnused-4.2.2/bin/sed."
```
Otherwise seems to work.

Unrelated to this PR: A bit weird we only expose growpart I think, when the upstream package provides several more.

---

Review status: 0 of 2 files reviewed at latest revision, all discussions resolved, some commit checks failed.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17015#-:-KMpKhV5vGxVZDH_tcfs:1466609322)_
