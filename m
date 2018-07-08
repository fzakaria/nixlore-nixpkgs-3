From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: add support for `keybase://` protocol
Date: Sun, 08 Jul 2018 07:41:51 +0000
Message-ID: <43196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43196
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a repo hosted with [keybase](https://keybase.io/blog/encrypted-git-for-everyone) that I'd like to install with Nix. I tried using `fetchgit` with the `keybase://` protocol and I got the error `fatal: Unable to find remote helper for 'keybase'`. I tried adding `keybase` to the `buildInputs` but that did not help.

There's also the question of how to pass the Keybase credentials?

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.4-1-zen, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre144572.9720833743f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43196
