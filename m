From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option broken on NixOS 18.03
Date: Sun, 25 Mar 2018 21:48:57 +0000
Message-ID: <37802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37802
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just upgraded from NixOS 17.09 to 18.03 and found this:

```
$ nixos-option environment.systemPackages
/run/current-system/sw/bin/nixos-option: line 154: $'1mwarning:\E[0m': command not found
```

(I know 18.03 isn't released yet, but it's only a few days away.)

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131537.f61244da2e4 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre131537.f61244da2e4"`
 - channels(bfo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37802
