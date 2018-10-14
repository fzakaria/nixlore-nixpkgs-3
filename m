From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `signal-desktop` unstable version has expired
Date: Sun, 14 Oct 2018 21:20:57 +0000
Message-ID: <48436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48436
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`signal-desktop` reports
> This version of Signal Desktop has expired. Please upgrade to the latest version to continue messaging."

### Steps to reproduce

Update `unstable` channel. Install `signal-desktop` on `unstable` channel. Run `signal-desktop`. See error message at top of screen.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, NixOS, 18.03.133308.e85e0c2cafd (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133308.e85e0c2cafd, unstable-19.03pre155123.32bcd72bf28"`
 - channels(matt): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48436
