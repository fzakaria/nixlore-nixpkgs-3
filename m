From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The name org.freedesktop.fwupd was not provided by any .service files
Date: Wed, 01 May 2019 10:07:31 +0000
Message-ID: <60619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60619
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
first time trying fwupd to update my bios but none of the command seems effective, and end with 
`The name org.freedesktop.fwupd was not provided by any .service files` 


### Steps to reproduce

```
$ nix run nixpkgs.fwupd
$ fwupdmgr get-devices
The name org.freedesktop.fwupd was not provided by any .service files
```
(same result with sudo fwupdmgr)

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09.git.def87c6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-hardware, nixos-18.09.2505.46d3867a08a"`
 - channels(teto): `""`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60619
