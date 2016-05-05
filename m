From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsndfile: pass AudioToolbox framework on darwin
Date: Thu, 05 May 2016 22:48:05 +0000
Message-ID: <15251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15251
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  ## \- [ ] Linux

The libsndfile build system wants this framework when building on
darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15251
base-commit: 249dcabb33bfa2db2f7a8568c1662069d29f1f44
