From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] galen: 2.2.4 -> 2.3.0
Date: Thu, 14 Jul 2016 13:58:37 +0000
Message-ID: <16957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16957
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is just a regular minor version update with some new features and bugfixes.
According to the [release notes](http://galenframework.com/post/2016-07-13-version-2.3-is-released/) galen now requires Java 8, so I explicitly set this version.
I’ve also replaced the jdk dependency with jre because jdk is not needed in this case as we are only downloading the pre-build jar file and don’t compile it our self.
###### Things done
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16957
base-commit: 11a2edc2ea17411699ccf5196b84898dd2d91302
