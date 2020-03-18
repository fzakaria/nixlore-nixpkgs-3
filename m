From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ant-theme: hash missmatch in FOD
Date: Wed, 18 Mar 2020 08:27:54 +0000
Message-ID: <82833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82833
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While building ant-theme 3.0 with latest master the following error occurs:
```
 hash mismatch in fixed-output derivation '/nix/store/yd5prhffv26wzhk6ivr05dg1n1aamlas-ant-theme-1.3.0':
   wanted: sha256:07iv4jangqnzrvjr749vl3x31z7dxds51bq1bhz5acbjbwf25wjf
   got:    sha256:1nc66xh5yl794cpfsgvmfh31lmycjlssh1jjrsz654wymas4b35d
```

**To Reproduce**
Steps to reproduce the behavior:
1. Build ant-theme

**Expected behavior**
- builds

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(maciej): `"nixpkgs-20.09pre217312.d5dda83d915"`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423, nixos-hardware"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82833
