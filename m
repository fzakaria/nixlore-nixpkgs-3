From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: help does not function in --pure shell
Date: Sun, 17 Jul 2016 09:58:06 +0000
Message-ID: <17034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17034
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The help function does not work with `nix-shell --pure` because it cannot find `less`.
### Steps to reproduce

```
$ nix-shell -p python --pure --run "python -c 'import sys; help(sys)'"
sh: less: command not found
```
## Technical details
- 16.09.git.0ad8d0b (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17034
