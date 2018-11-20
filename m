From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kpcli: prompt shows ".kpcli-wrapped"
Date: Tue, 20 Nov 2018 15:47:53 +0000
Message-ID: <50845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50845
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Minor cosmetic issue: when using kpcli, the prompt shown to the user says ".kpcli-wrapped:/>" instead of the usual "kpcli:/>".

### Steps to reproduce

```
$ nix-shell -p kpcli
$ kpcli
.kpcli-wrapped:/>
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03.git.5e3d57a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(delroth): `""`
 - channels(root): `"nixos-19.03pre158246.6141939d6e0"`
 - nixpkgs: `/home/delroth/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50845
