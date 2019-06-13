From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tootle - has no icons , crash on startup after add account
Date: Thu, 13 Jun 2019 15:43:19 +0000
Message-ID: <63089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63089
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi @dtzWill 
i open 3 issues on tootle  : https://github.com/bleakgrey/tootle
No icons 
![Selection_023](https://user-images.githubusercontent.com/1702929/59446476-dddefa00-8e01-11e9-961a-4be0c3f444e1.png)
Impossible to mdify setting 
crash after append a new account.



### Steps to reproduce
Just install and launch application


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/m57p0m5m6fz7j58g1bamsrxq5prsgpl2-bash-interactive-4.4-p23-dev
copying path '/nix/store/m57p0m5m6fz7j58g1bamsrxq5prsgpl2-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.50, NixOS, 19.03.172880.49dc8087a20 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172880.49dc8087a20"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63089
