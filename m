From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading pytest has broken multiple packages
Date: Mon, 22 Jan 2018 13:32:54 +0000
Message-ID: <34143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34143
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On unstable, I'm not able to build the following Python packages: `pytest-cram`, `nbstripout` and `pytest-flake8`. I suppose this is related to an upgrade of pytest.

### Steps to reproduce

For instance,

```
nix-shell -p pythonPackages.pytest-cram
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 18.03.git.3a763b9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34143
