From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Genymotion can't find virtualbox
Date: Fri, 07 Feb 2020 10:25:55 +0000
Message-ID: <79440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79440
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When starting genymotion, it complains about the fact that it doesn't find virtualbox engine.

**To Reproduce**

- Install virtualbox and genymotion packages
https://github.com/eoli3n/nix-config/blob/master/modules/includes/desktop-packages.nix#L42
- Run genymotion

**Expected behavior**
Working genymotion

**Screenshots**
![genymotion](https://user-images.githubusercontent.com/14223657/74021755-6d8e7580-499c-11ea-9308-132e8a477246.png)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: genymotion
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79440
