From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux-2.6 missing manpage
Date: Tue, 20 Feb 2018 20:51:53 +0000
Message-ID: <35242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35242
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have tmux-2.6 installed via Nix and it doesn't have any manpages. `~/.nix-profile/share/man/man1` includes manpages for 2 other Nix-installed tools but doesn't have a manpage for tmux.

### Steps to reproduce
I ran `nix-env -i tmux`.


## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre122433.8a7b2f889dd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35242
