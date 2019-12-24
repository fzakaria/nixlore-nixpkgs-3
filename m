From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina RDP plugin does not load
Date: Tue, 24 Dec 2019 03:50:36 +0000
Message-ID: <76350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76350
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Remmina can not be used as an RDP client due to a packaging bug in NixOS.

**To Reproduce**
Steps to reproduce the behavior:
1. start remmina
2. notice in your terminal: `Error: /nix/store/5jwjz069s0b8dvqkh6lmp5vd8fdsjhzd-remmina-1.3.7/lib/remmina/plugins/remmina-plugin-rdp.so: undefined symbol: freerdp_settings_set_string`

**Expected behavior**
The RDP plugin should work.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5-hardened, NixOS, 20.03.git.ed57285 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(delroth): `""`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: remmina
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76350
