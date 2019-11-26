From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anydesk package fails to install: Source 404
Date: Tue, 26 Nov 2019 05:04:35 +0000
Message-ID: <74248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74248
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Anydesk package fails to install

https://download.anydesk.com/linux/anydesk-4.0.1-amd64.tar.gz is missing (404)

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA anydesk

**Expected behavior**
It installs.

**Screenshots**
Log: https://paste.mkg20001.io/emuvozijon.sql

**Additional context**
Likely just outdated version, using the latest version tarball should fix it.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-23-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(maciej): `"nixpkgs-19.09.1300.08e503bac6d"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

NOTE: also tested on master in VM, same result

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.anydesk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74248
