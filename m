From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot set default cpu frequency governor
Date: Sat, 06 Jul 2019 04:13:26 +0000
Message-ID: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have the following in my `configuration.nix`:

```nix
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "powersave";
  };
```

But when I boot, the governor is set to `performance`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57, NixOS, 19.03.173052.aef662d2eb5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(felix): `"nixpkgs-19.09pre184359.73392e79aa6"`
 - channels(root): `"nixos-19.03.173052.aef662d2eb5, nixos-hardware, nixpkgs-unstable-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/home/felix/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64368
