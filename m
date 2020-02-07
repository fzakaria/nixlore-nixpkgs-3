From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?IDLE_(Python=E2=80=99s_Integrated_Development_and_Learning_Envi?= =?utf-8?q?ronment)_fails_do_run?=
Date: Fri, 07 Feb 2020 23:31:44 +0000
Message-ID: <79484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79484
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

[IDLE](https://docs.python.org/3/library/idle.html) (Python’s Integrated Development and Learning Environment), which belongs to package `python3`, fails do run because it cannot import `Tkinter`

```
$ nix-shell -p python3
$ idle
** IDLE can't import Tkinter.
Your Python may not be configured for Tk. **
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.0, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79484
