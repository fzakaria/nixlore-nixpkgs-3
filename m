From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/flannel fails
Date: Tue, 03 Dec 2019 21:42:11 +0000
Message-ID: <74941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74941
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nixos/tests/flannel` does not succeed.

**To Reproduce**
`nix-build nixpkgs/nixos/tests/flannel.nix`

**Expected behavior**
The test should pass.

**Additional context**
Was attempting to port the test to python, couldn't find a useful test success case with the current setup or with several variations. Not sure if flannel is just broken or the original test was bad.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.14, NixOS, 19.09.1471.d387c2dd552 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1471.d387c2dd552, nixos-hardware, unstable-20.03pre203904.bb1013511e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74941
