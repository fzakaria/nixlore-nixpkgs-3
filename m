From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 12:35:40 +0000
Message-ID: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sddm update in commit 0b1ddbfd6dc1acfa7b5bb46c096a804a1ea23c4f broke sddm. It crashes at startup with the following error message:

```
*** Error in `/nix/store/22d8gkdcjlx77ip50zayx73zrd60ig58-sddm-0.13.0/bin/sddm': corrupted double-linked list: 0x096a1490 ***
```

/cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11224
