From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build octave with glpk
Date: Sun, 15 Jul 2018 22:03:34 +0000
Message-ID: <43585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43585
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix 
## Issue description
error: glpk: support for GNU Linear Programming Kit was unavailable or disabled when Octave was built

### Steps to reproduce
$ nix-env -iA nixos.octave
$ octave
> glpk ([1;2],[1,2;3,4],[600;800])

I'm tray rebuild octave with add nativeBuildInputs = [ glpk ];
This building but not have effect
If You see way, please tell me

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132750.91b286c8935 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - channels(nick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43585
