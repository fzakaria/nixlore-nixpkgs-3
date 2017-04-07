From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: remove duplicate `wrapperDir` PATH addition
Date: Fri, 07 Apr 2017 09:53:19 +0000
Message-ID: <24703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Duplicate `wrapperDir` PATH addition should be removed. Correct PATH addition is already defined [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/default.nix#L169).

###### Things done

- Built on platform(s)
   - [x] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24703
base-commit: 78adf1832f2bec0cb90141202262ca5f7b9a7a30
