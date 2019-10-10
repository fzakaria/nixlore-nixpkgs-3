From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.09 CopyQ doesn't start
Date: Thu, 10 Oct 2019 07:24:13 +0000
Message-ID: <70896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70896
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
ERROR: QtFatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
ERROR:     (:0, )
terminate called after throwing an instance of '(anonymous namespace)::ExceptionQtFatal'
  what():  This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
 (:0, )
[1]    5804 abort (core dumped)  copyq
```

**To Reproduce**
Steps to reproduce the behavior:
1. use 19.09 channel
2. install copyq
3. try to start it

**Expected behavior**
The application starts without problems

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.716.88bbb3c8096 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.716.88bbb3c8096"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: copyq
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70896
