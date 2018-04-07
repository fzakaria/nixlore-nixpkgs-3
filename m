From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: Fixes in-text callouts and screen callouts.
Date: Sat, 07 Apr 2018 20:24:28 +0000
Message-ID: <38569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38569
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Inline and in `screen` output callouts did not have the proper rules applied. This made them comically big.

###### Before

![20180407153754](https://user-images.githubusercontent.com/132835/38460015-dc385bb4-3a7f-11e8-83b4-0f0b65c9e7c1.png)

![20180407153731](https://user-images.githubusercontent.com/132835/38460024-ed89ce16-3a7f-11e8-91e0-7fbc81a08d05.png)

###### After

![20180407153800](https://user-images.githubusercontent.com/132835/38460017-e4d658d4-3a7f-11e8-8313-ff51b333d894.png)

![20180407153738](https://user-images.githubusercontent.com/132835/38460025-f0ef42fc-3a7f-11e8-8a38-edf8698e9c47.png)

**This will need to be cherry-picked appropriately for 18.03**, thanks!

##### Things done

- [x] Built using `nixos-homepage` pointing to my nixpkgs checkout.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38569
base-commit: e1dee4efcbffc72260025078bf8297a3b732509c
