From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmw derivation produces the wrong version
Date: Mon, 30 Apr 2018 12:25:02 +0000
Message-ID: <39712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39712
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The version claimed to be produced by the openmw derivation is `0.43.0`, however once installed it is still version `0.42`

### Steps to reproduce

```
nix-env -f '/path/to/latest/nixpkgs' -iA openmw
openmw --version
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-sabayon, Sabayon, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(avery): `"nixpkgs-18.09pre135090.c86c9b202e4"`
 - channels(root): `""`
 - nixpkgs: `/home/avery/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39712
