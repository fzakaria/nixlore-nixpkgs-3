From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snowman is broken due to Qt
Date: Thu, 23 Jan 2020 18:42:24 +0000
Message-ID: <78382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78382
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
snowman is broken, due to the common Qt-problem:

```
$ snowman
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```


**To Reproduce**
Install and try to run snowman.

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 4.19.93, NixOS, 19.09....
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3`
- channels(root): `"nixos-19.09.1907.63a3564987d"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78382
