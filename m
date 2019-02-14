From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when using resolvectl
Date: Thu, 14 Feb 2019 14:35:07 +0000
Message-ID: <55765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55765
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
❯ resolvectl status
Failed to get global data: Unit dbus-org.freedesktop.resolve1.service not found.
```

Any `resolvectl` produces this error.

### Steps to reproduce

See above.

## Technical details

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2127.5225d4bf019 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2137.168cbb39691, nixos-hardware"`
 - channels(asymmetric): `"home-manager-18.09, nixos-unstable-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55765
