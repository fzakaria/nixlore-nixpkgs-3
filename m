From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attribute 'buildPythonApplication' missing in multibootusb
Date: Mon, 17 Sep 2018 20:06:23 +0000
Message-ID: <46798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46798
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On MacOS, `nix-env -qc` gives the following error:

```
error: attribute 'buildPythonApplication' missing, at /nix/store/b4yn2qhc6hwmzbsq3qmmz6jldlpqzg4s-nixpkgs-19.03pre152754.f456d7f5753/nixpkgs/pkgs/applications/misc/multibootusb/default.nix:2:1
```

### Steps to reproduce

```
% nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
% nix-channel --update
unpacking channels...
% nix-env -qc
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(smaret): `"nixpkgs-19.03pre152754.f456d7f5753"`
 - nixpkgs: `/Users/smaret/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46798
