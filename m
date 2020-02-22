From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris appears to be missing libbsd.
Date: Sat, 22 Feb 2020 23:53:22 +0000
Message-ID: <80844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80844
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I start a scummvm game installed via the gog.com integration, I get an error in the logs about libbsd.so.0:

```
Running /home/sean/.local/share/lutris/runners/scummvm/bin/scummvm --extrapath=/home/sean/.local/share/lutris/runners/scummvm/share/scummvm --themepath=/home/sean/.local/share/lutris/runners/scummvm/share/scummvm --aspect-ratio --subtitles --fullscreen --gfx-mode=3x --path=/home/sean/Games/blade-runner/Blade Runner/ bladerunner
/home/sean/.local/share/lutris/runners/scummvm/bin/scummvm: error while loading shared libraries: libbsd.so.0: cannot open shared object file: No such file or directory
Waiting on children
Exit with returncode 127
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install Blade Runner from gog.com using Lutris.
2. Start Blade Runner.

**Expected behavior**
Game starts without any problems.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 19.09.2145.c2c5dcc00b0 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2145.c2c5dcc00b0, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80844
