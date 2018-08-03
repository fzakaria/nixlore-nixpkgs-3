From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: konsole: segfault
Date: Fri, 03 Aug 2018 07:37:55 +0000
Message-ID: <44388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44388
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
 konsole[18020]: segfault at 9 ip 00007f4f948b8b92 sp 00007ffd45213888 error 4 in libQt5XcbQpa.so.5.10.1[7f4f94875000+124000]
```

### Steps to reproduce
Unknown, but I closed around 20 terminals via `killall bash`. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.git.d0c868e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44388
