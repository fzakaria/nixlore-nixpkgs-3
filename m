From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stat: unrecognized option '--printf'
Date: Tue, 05 Feb 2019 15:12:34 +0000
Message-ID: <55272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55272
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi !
When I do a `nix-rebuild` I have a strange output about 
```
stat: unrecognized option '--printf'
[...]
WARNING: bad ownership on /nix/var/nix/gcroots/per-user/vskilet, should be 1111
```

### Steps to reproduce
`nixos-rebuild switch -I nixpkgs=/home/vskilet/nixpkgs/`


## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.14.96, NixOS, 18.09.git.1a69533 (Jellyfish)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.1.3`
- channels(victor): `""`
- channels(root): `"nixos-18.09.2030.06808d4a140, nixos-unstable-19.03pre155751.45a419ab5a2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55272
