From: "Necronian" <Necronian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-synapse requires pynacl==0.3.0
Date: Wed, 14 Feb 2018 10:41:27 +0000
Message-ID: <34959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34959
X-GitHub-Login: Necronian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pynacl was updated from 0.3.0 to 1.2.1 however matrix-synapse depends on pynacl==0.3.0 and therefore will no longer build.

### Steps to reproduce


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03pre127302.e860b651d6e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127867.6acfa356ddc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34959
