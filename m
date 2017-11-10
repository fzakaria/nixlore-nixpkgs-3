From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atd not starting
Date: Fri, 10 Nov 2017 16:08:00 +0000
Message-ID: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Nov 10 17:06:51 terry atd[31578]: Cannot change to /var/spool/atjobs: Permission denied
```

### Steps to reproduce

```
services.atd.enable = true;
```

and `sudo nixos-rebuild test`.

## Technical details

* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre119245.5cfd049a03"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31485
