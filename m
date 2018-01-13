From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nikola: included media directive needs micawber (Python Module)
Date: Sat, 13 Jan 2018 06:20:03 +0000
Message-ID: <33825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33825
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While building a static website and also in the final result appears this warning:

`In order to use the media directive, you must install the "micawber" Python package.`

Example: https://davidak.de/blog/175-davideo-design/

cc @jluttine

### Steps to reproduce

```
nix-shell -p python36Packages.Nikola
nikola build
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.11, NixOS, 17.09.2610.d83c8080d1e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(davidak): `""`
 - channels(root): `"nixos-17.09.2631.0653b73bf61"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33825
