From: "btlvr" <btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `screenfetch` installed from nixpkgs gives error message
Date: Fri, 27 Dec 2019 00:15:12 +0000
Message-ID: <76561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76561
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've installed the `screenfetch` package from nixpkgs. When I run `screenfetch`, the following is printed before the expected screenfetch output:

```
awk: cmd. line:7: warning: regexp escape sequence `\"' is not a known regexp operator
```

**To Reproduce**
Steps to reproduce the behavior:
1. install `screenfetch`
2. run `screenfetch`

**Expected behavior**
There should not be an error message. 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.88, NixOS, 19.09.1548.3a1861fcabc (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76561
