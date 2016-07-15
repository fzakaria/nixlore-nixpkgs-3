From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: 6.2.2 -> 6.3.0
Date: Fri, 15 Jul 2016 07:27:43 +0000
Message-ID: <16975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16975
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating `nodejs-6_x` from `6.2.2` to `6.3.0` - [Changelog](https://github.com/nodejs/node/blob/master/doc/changelogs/CHANGELOG_V6.md#6.3.0)

**Caveat**: I did not manage to get it to compile with the inspector enabled on OSX. I will open a separate issue for this. At the moment I'd rather have the most recent nodejs without inspector than no recent nodejs on OSX at all.
###### Things done
- Built on platform(s)
  - [X] NixOS
  - [X] OS X
  - [ ] Linux
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16975
base-commit: bed2a14afaf720ca9f2c0f6a747ca8f8490ddbab
