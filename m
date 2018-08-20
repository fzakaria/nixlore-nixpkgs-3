From: "dmmarkov" <dmmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Mon, 20 Aug 2018 14:49:16 +0000
Message-ID: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385
X-GitHub-Login: dmmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Remove patch from upstream. 

Use the most relevant version.

I split outputs to out, dev and man, because sometimes not everybody need man or dev when using only binary files.

###### Things done

- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45385
base-commit: 61c0adfbc11da6cbc20ec7482ac1b96ae7d1d2a5
