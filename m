From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Technical details command does not work everywhere
Date: Tue, 13 Nov 2018 22:19:24 +0000
Message-ID: <50331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50331
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-shell -p nix-info --run "nix-info -m"
```

returns 

```
error: undefined variable 'nix-info' at (string):1:94
(use '--show-trace' to show detailed location information)
```

## Technical details
Impossible to run command, but nixos-18.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50331
