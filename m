From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils: upgrade to 2.31.x
Date: Fri, 21 Sep 2018 14:02:24 +0000
Message-ID: <47128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47128
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Now that we've branched off 18.09, it's probably a good time to update binutils. There are quite a few CVEs open against binutils-2.30, but I think we should try to patch 18.03 and 18.09 and update master.

### Steps 

* [x] update on master to 2.31
* [ ] patch nixos-18.09
* [ ] ~patch nixos-18.03~ (support ended)

There is already an attempt to patch binutils-2.30 in #41042.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47128
