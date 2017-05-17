From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib platform parsing: Fix windows support to conform to LLVM, take 2
Date: Wed, 17 May 2017 15:36:09 +0000
Message-ID: <25859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25859
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Second attempt at pull request #25275

This reverts commit b70924bd80918d153a5e2023afd7647ae7b24a12,
reapplying 2282a5774cd80567644a44d31585bf965a55f9ec

#25275 ensures regression will not happen again, as lib tests are now run as part of Travis job.

###### Things done

- Evaluated tests locally

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25859
base-commit: f3c989babdcadb296b8e98b8b7572d229a3838fb
