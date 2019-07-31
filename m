From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Can't find efibootmgr
Date: Wed, 31 Jul 2019 13:56:46 +0000
Message-ID: <65658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65658
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As I am trying to upgrade my XPS 13, fwupd can't find `efibootmgr`
```
Failed to execute child process “efibootmgr” (No such file or directory)
```

**To Reproduce**

```
# fwupdmgr update
Downloading 0.1.5.0 for XPS 13 9380 System Firmware...
Decompressing…           [***************************************]
Authenticating…          [***************************************]
Updating XPS 13 9380 System Firmware…                            ]
Scheduling…              [***************************************]
Failed to execute child process “efibootmgr” (No such file or directory)
```

**Expected behavior**
Update completes

**Additional context**
I am using nixos-unstable

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.0, NixOS, 19.09pre185259.362be9608c3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186460.c4fec1c6314, nixos-19.03-19.03.173182.96151a48dd6, nixos-unstable-19.09pre186460.c4fec1c6314"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65658
