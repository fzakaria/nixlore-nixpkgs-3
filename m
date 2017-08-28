From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install vcsh in nixos-stable
Date: Mon, 28 Aug 2017 08:34:47 +0000
Message-ID: <28630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28630
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't install `vcsh` in nixos-stable 17.03 with
```
trying https://patch-diff.githubusercontent.com/raw/RichiH/vcsh/pull/228.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1808    0  1808    0     0   1808      0 --:--:-- --:--:-- --:--:--  3018
output path ‘/nix/store/glixqp5ki6haspaq80b5cm3ab8h8awsa-228.patch’ has sha256 hash ‘0sdn4mzrhaynw85knia2iw5b6rgy0l1rd6dwh0lwspnh668wqgam’ when ‘04djxdqzrza3p6q7qm9c84inlj34khabz90j5smnjv5gyzc43c90’ was expected
```

### Steps to reproduce

Using the current `nixos-stable` 17.03, `nixos-rebuild switch` will break if `vcsh` is in the list of ` environment.systemPackages.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
[root@nixbox:/home/vagrant]# nixos-version
17.03.1759.e56d163c96 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28630
