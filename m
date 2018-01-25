From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redundant option for specifying ip address?
Date: Thu, 25 Jan 2018 15:24:28 +0000
Message-ID: <34257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34257
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There is
`networking.interfaces.<name?>.ipAddress` and
`networking.interfaces.<name?>.ip4.address` and
`networking.interfaces.<name?>.ip6.address`.

If there exists a relationship between these, perhaps the documentation could mention this?

It's my current understanding that in the case of an IPv4 address `networking.interfaces.<name?>.ipAddress` is the same as `networking.interfaces.<name?>.ip4.address`. Can someone confirm?

### Steps to reproduce
`man configuration.nix`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34257
