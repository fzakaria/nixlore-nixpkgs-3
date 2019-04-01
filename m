From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bittorrent nixos test times out nondeterministically
Date: Mon, 01 Apr 2019 12:01:09 +0000
Message-ID: <58672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58672
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[Sometimes](https://hydra.nixos.org/build/91463793), the bittorrent test will fail by timing out with a repeating

```
client1: running command: test -e /tmp/test.tar.bz2
client1: exit status 1
```


### Steps to reproduce

Repeatedly run the nixos/tests/bittorrent.nix test.

## Technical details

Occurs on 18.09 (3eed6d45739bfb6ef4e74837199021fe129a1f1f) and 19.03 (2b886865cfa1109b7f32b5758c78a319e4b2dcda), have yet to test master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58672
