From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incompatible chrome and chromedriver
Date: Mon, 20 Apr 2020 18:17:23 +0000
Message-ID: <85629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Chrome and Chromedriver are incompatible on my install.

**To Reproduce**
Steps to reproduce the behavior:
1. Install chrome and chromedriver from nixpkgs
2. Try using chrome with selenium.
3. Get this error
    This version of ChromeDriver only supports Chrome version 78


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.108, NixOS, 19.09.2218.a81842b6994 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2218.a81842b6994"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85629
