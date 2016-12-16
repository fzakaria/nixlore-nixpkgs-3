From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uxrvtd: Fix clipboard
Date: Fri, 16 Dec 2016 19:56:53 +0000
Message-ID: <21213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21213
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Without either xsel (called by default) or xclip in the path the urxvt daemon can't access the primary selection/clipboard.

###### Things done

- [x] Tested
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21213
base-commit: 086e5d09a1f364b427ed27817c44dd563180eb28
