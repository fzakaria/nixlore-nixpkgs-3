From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox esr won't build on nixos-unstable 6c064e6b1f3
Date: Thu, 19 Apr 2018 05:21:55 +0000
Message-ID: <39134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39134
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I get the folowing error:
```
building '/nix/store/cxkz3iypgg3l6qrs7hm56ikczsqvpmw5-firefox-52.7.3esr.drv'...
building '/nix/store/d2p3372zqd5rzmfhi70mljbx65x37cqw-source.drv'...

trying https://github.com/ryanoasis/nerd-fonts/archive/2.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    230      0 --:--:-- --:--:-- --:--:--   230
ln: failed to create symbolic link './firefox.png': File exists
builder for '/nix/store/cxkz3iypgg3l6qrs7hm56ikczsqvpmw5-firefox-52.7.3esr.drv' failed with exit code 1
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.0, NixOS, 18.09.git.b6a6f26 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(bart): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39134
