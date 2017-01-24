From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping: setuid for fping6
Date: Tue, 24 Jan 2017 10:45:19 +0000
Message-ID: <22087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22087
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The new fping6 binary (#21950) needs to be setuid same as fping binary to be used by smokeping.

###### Things done
- [x] Used this change for a week on our smokeping instance
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22087
base-commit: 303a5a4e72aff5a0bb28535fe1f73c109738b490
