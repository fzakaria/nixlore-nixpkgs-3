From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seafile-client 6.1.8 fails to build
Date: Fri, 29 Jun 2018 14:05:38 +0000
Message-ID: <42772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42772
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

seafile-client 6.1.8 fails to build at cmake configuration step with the following error message:

```
CMake Error at CMakeLists.txt:802 (QT5_USE_MODULES):
  Unknown CMake command "QT5_USE_MODULES".
```

### Steps to reproduce

run `nix-env -iA nixos.seafile-client`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre144572.9720833743f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre143771.a8c71037e04, nixpkgs-18.09pre144572.9720833743f, unstable-small-18.09pre144572.9720833743f"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42772
