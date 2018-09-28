From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $EDITOR is set to nano with "services.emacs.defaultEditor = true"
Date: Fri, 28 Sep 2018 22:50:00 +0000
Message-ID: <47503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47503
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My config has:
```
services.emacs = {
  enable = true;
  defaultEditor = true;
  };
```
but I get:
```
echo $EDITOR
nano
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03pre153701.46651b82b87 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47503
