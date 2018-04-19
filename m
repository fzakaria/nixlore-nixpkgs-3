From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /nix/store/.links is 29G
Date: Thu, 19 Apr 2018 05:44:55 +0000
Message-ID: <39135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39135
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
du -h /nix/store/.links
29G	/nix/store/.links
```

What is this dir for?
Why is it so big?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/39135
