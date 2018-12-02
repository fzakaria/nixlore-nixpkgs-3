From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrfsProgs fails to build on master
Date: Sun, 02 Dec 2018 22:53:35 +0000
Message-ID: <51413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51413
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
checking for a Python interpreter with version >= 3.4... none
configure: error: no suitable Python interpreter found
```

Full build logs: https://gist.github.com/delroth/c051107ca2523e8fe4a2e5dca0b480f2

### Steps to reproduce

nix-shell -I nixpkgs=/path/to/nixpkgs -p btrfsProgs

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.80-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(delroth): `"nixpkgs-19.03pre159844.7a9acea944d"`
 - nixpkgs: `/home/delroth/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51413
