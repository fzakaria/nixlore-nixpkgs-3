From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't resume after hibernate
Date: Sun, 12 Jan 2020 23:22:26 +0000
Message-ID: <77584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77584
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Machine doesn't resume after hibernate. Instead it goes through cold boot.

### Steps to reproduce

`systemctl hibernate`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 19.09.1300.08e503bac6d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1300.08e503bac6d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
https://github.com/niobium0/nixos-configs
[hibernate.log](https://github.com/NixOS/nixpkgs/files/4051745/hibernate.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77584
