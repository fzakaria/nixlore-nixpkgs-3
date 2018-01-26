From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aspell cannot find installed dictionaries when using nix-shell
Date: Fri, 26 Jan 2018 23:08:03 +0000
Message-ID: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell -p aspell aspellDicts.en

[nix-shell:~]$ aspell dump dicts
<no result>
```
### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-5-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(ych): `"nixpkgs-18.03pre126020.931a0b8be80"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34308
