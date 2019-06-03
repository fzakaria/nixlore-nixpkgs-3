From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caja dropbox does not build
Date: Mon, 03 Jun 2019 14:28:26 +0000
Message-ID: <62612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62612
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
caja-dropbox does not build and throws error:
```
error: pygtk-2.24.0 not supported for interpreter python3.7
```


### Steps to reproduce
run `nix-env -i caja-dropbox`


## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.47, NixOS, 19.09pre181392.4ab1c14714f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(alex): `""`
 - channels(root): `"nixos-19.09pre181392.4ab1c14714f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62612
