From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: Option `virtualisation.qemu.program' has no description
Date: Mon, 17 Jun 2019 08:44:23 +0000
Message-ID: <63299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63299
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I get lots of warnings while evaluating nixos/release-combined.nix on nixos-unstable a1dd419c1ff:
```
trace: warning: Option `virtualisation.qemu.program' has no description.
```

### Steps to reproduce

nix-instantiate nixos/release-combined.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-51-generic, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/home/local/ck/code/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63299
