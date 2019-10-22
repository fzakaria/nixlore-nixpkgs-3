From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eagle package broken
Date: Tue, 22 Oct 2019 09:49:15 +0000
Message-ID: <71649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71649
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Eagle does not start anymore. When starting it from the command line I get the following message:

```
$ eagle
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install eagle
2. Start it by calling `eagle`

**Expected behavior**
Instead of getting an error message on the console, I'd expect the software to show a graphical window.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.809.5000b1478a1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.809.5000b1478a1, unstable-19.09pre192418.e19054ab3cd"`
 - channels(matthias): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: [ eagle ]
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71649
