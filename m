From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: APL keyboard layout not accessible
Date: Tue, 17 Mar 2020 00:41:18 +0000
Message-ID: <82763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82763
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The apl keyboard does not work

**To Reproduce**
```nix
services.xserver.layout = "us,apl";
services.xserver.xkbOptions = "grp:swtich";
```

you can also see this by running

```bash
$ setxkbmap apl
Error loading new keyboard description
```

**Expected behavior**
It's possible to switch to the apl keyboard layout.
In this case by holding the right alt key.

**Additional context**
This does work for other layouts such as `us,dvorak`, and worked before 19.08

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.14, NixOS, 19.09.1957.57c35c63004 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"musnix, nixos-19.09.1957.57c35c63004"`
 - channels(isaac): `"nixos-18.03-18.03.133402.cb0e20d6db9, nixos-19.03-19.03.173684.c8db7a8a16e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82763
