From: "AdrianVovk" <AdrianVovk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DMD or related packages are broken on NixOS 18.09
Date: Sun, 13 May 2018 22:49:08 +0000
Message-ID: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461
X-GitHub-Login: AdrianVovk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

dmd/druntime/phobos (Not exacly sure which one - I don't know the language) fails to build.

I tried to install Tilix on NixOS 18.09 and it fails with [this log](https://pastebin.com/sTkAWeaf). I know nothing about D so I cannot give many more details. I do not know exactly where or why it fails.

### Steps to reproduce

Try to install tilix on NixOS 18.09. It will fail because dependencies failed to build.

## Technical details
```
Please warning: Nix search path entry '/home/adrian/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '/home/adrian/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - channels(adrian): `""`
warning: Nix search path entry '/home/adrian/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40461
