From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jq manpage not linked
Date: Sat, 09 Feb 2019 13:10:18 +0000
Message-ID: <55478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55478
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just installed jq version 1.6 on macOS. The man page makes it to the nix store, but not into the nix profile.

### Steps to reproduce

    $ nix-env -iA nixpkgs.jq
    $ man jq
    No manual entry for jq

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(rob): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/Users/rob/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55478
