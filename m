From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There is no 32-bit libglvnd package
Date: Wed, 13 May 2020 16:13:37 +0000
Message-ID: <87747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87747
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is no 32-bit libglvnd package which means it cannot be used as package32

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to set (or use with `pkgs.buildEnv`) libglvnd-32bit

**Expected behavior**
Build suceeds

**Screenshots**
N/A

**Notify maintainers**
@FRidh

```
error: attribute 'maintainers' in selection path 'nixpkgs.libglvnd.meta.maintainers' not found
```

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev
copying path '/nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute: libglvnd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87747
