From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix on Mac is broken
Date: Tue, 16 Oct 2018 14:35:27 +0000
Message-ID: <48568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48568
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
nix --version
nix (Nix) 2.1.3
```

`nix upgrade-nix` returns:

```
error: not an absolute path: '.nix-profile-1-link'
```

The error message is also not exactly clear. 

### Steps to reproduce
Unknown, but `nix upgrade-nix` was executed twice.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-18.09pre134915.0288f77c300"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48568
