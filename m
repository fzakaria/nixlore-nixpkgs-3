From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strongswan: doesn't build on master
Date: Thu, 20 Dec 2018 01:09:18 +0000
Message-ID: <52552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52552
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://hydra.nixos.org/build/86067092

This is addressed on staging by https://github.com/NixOS/nixpkgs/pull/51787 which doesn't seem appropriate for master due to the amount of rebuilds.

The build failure is blocking two tests on the `nixos-unstable` channel.

### Steps to reproduce

```
$ nix-build -A strongswan
```

## Technical details

master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52552
