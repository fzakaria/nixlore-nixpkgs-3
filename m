From: "aidabeorn" <aidabeorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mopidy: Include pip modules with the installation of mopidy
Date: Wed, 11 Apr 2018 10:31:11 +0000
Message-ID: <38758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38758
X-GitHub-Login: aidabeorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be nice if like with `services.mopidy.extensionPackages`, one could specify pip modules like `mopidy-mpris`, to allow for including newer modules that don't yet have a native nix package.



## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131792.becbe4dbe16"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38758
