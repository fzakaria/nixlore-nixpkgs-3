From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maxima has no readline support/strange configuration?
Date: Fri, 17 Aug 2018 14:41:04 +0000
Message-ID: <45268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45268
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I run maxima, I can't edit my input like in bash, octave etc.

### Steps to reproduce
run maxima, try to edit your input by using the arrow keys or so.
`(%i1) foobaar^[[D^[[D`

using any key combination for editing results in printed escape characters.
one exception ctrl-u. that does delete the whole line.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.03.133065.e42c07d78a1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(mcd): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45268
