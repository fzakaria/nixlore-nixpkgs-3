From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Functions to change and merge module options
Date: Sat, 24 Sep 2016 12:15:33 +0000
Message-ID: <18922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18922
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds two functions to enlarge the toolset of module options deprecation functions:
- `mkMergedOptionModule`: Enable to merge multiple removed options into a new one, and set the new value according to a function that can use the removed option values.
- `mkChangedOptionModule`: A single from version of `mkMergedOptionModule`; A `mkRenamedOptionModule` that can change the value.

This should bring more flexibility and backward compatibility for module options change.
###### Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18922
base-commit: 9eb91323bd54f1bf0cfd2b25044db41ad4ff1fd2
