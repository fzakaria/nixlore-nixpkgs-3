From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcgiwrap fails to build
Date: Sat, 28 May 2016 19:14:01 +0000
Message-ID: <15791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15791
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building fcgiwrap derivation, the following error is raised at configure step:

```
configure: error: systemd support requested but libraries not found
```

There was no recent change on fcgiwrap. Systemd is correctly listed as a dependency.
Useful link: https://github.com/gnosek/fcgiwrap/blob/master/configure.ac
### Steps to reproduce

Build the fcgiwrap derivation.
## Technical details
- System: NixOS: channel nixos-unstable
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: local clone of nixpkgs pointing to nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15791
