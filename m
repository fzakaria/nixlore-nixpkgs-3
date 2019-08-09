From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freeze after "Starting reboot"
Date: Fri, 09 Aug 2019 08:21:11 +0000
Message-ID: <66367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66367
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running the `reboot` command on my laptop it hangs at what looks like the last step of the shutdown process. My desktop machine with almost identical configuration reboots fine.

**To Reproduce**
Steps to reproduce the behavior:
1. Start desktop environment
2. Run `reboot`

**Expected behavior**
The laptop should reboot

**Additional context**
My laptop is a Samsung NP940X3L.

**Metadata**
```
$ nix run nixpkgs.nix-info --command nix-info --markdown | sed "s/$USER/username/" # package metadata 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61, NixOS, 19.03.173198.aeeb30a3b29 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173198.aeeb30a3b29"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66367
