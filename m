From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggested nox-review invocation in the PR template doesn't work
Date: Sat, 23 Sep 2017 00:36:03 +0000
Message-ID: <29684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29684
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
eqyiel@ayanami ~/git/personal/deployments/nixpkgs (git)-[networkmanager_openvpn-1.8.0] % nix-shell -p nox --run "nox-review wip"
Usage: nox-review [OPTIONS] COMMAND [ARGS]...

Error: No such command "wip".
```

### Steps to reproduce

Run that command

Probably related to this: https://github.com/NixOS/nixpkgs/issues/26392

## Technical details

* System: 18.03.git.3c2731e865 (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03pre-git
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29684
