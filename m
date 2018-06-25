From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3 "ImportError: No module named site"
Date: Mon, 25 Jun 2018 12:15:11 +0000
Message-ID: <42561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42561
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
python3 "ImportError: No module named site"
```

### Steps to reproduce
Replace `27` by `3` in the below code
```
#! /usr/bin/env nix-shell
#! nix-shell -i python27 -p "python27.withPackages(ps: with ps;[jinja2 docopt])"
print("")
```

## Additional information
There are many results for this error on Google for this issue in other distributions too. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.91b286c (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42561
