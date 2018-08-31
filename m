From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fbreader: 0.99.4 -> 0.99.6, switch to fetchFromGitHub, add more build options
Date: Fri, 31 Aug 2018 03:43:20 +0000
Message-ID: <45840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45840
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This, apparently, is not an official release (it's tagged, but the tarball is not available on the official site), but this repo is the official repo mentioned on the official site.

This fixes a bunch of very annoying bugs present 0.99.4, e.g.

```
$ FBReader filename
```

does not crash anymore. Yay!

###### Motivation for this change

I hate that crash.

###### Things done

- [X] Build and works for me on Linux.
- [ ] I added the plumbing for Darwin emulating other similar packages, but have not tested it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45840
base-commit: 582507627ff25298795f16897ecc7ff78fadf503
