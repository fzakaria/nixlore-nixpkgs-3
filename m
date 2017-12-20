From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stop cursor blinking in gnome-terminal
Date: Wed, 20 Dec 2017 13:17:22 +0000
Message-ID: <32892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32892
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wanted to stop cursor blinking in gnome-terminal, so I ended up learning about gsettings via https://wiki.gnome.org/Apps/Terminal/FAQ.

In order to configure gnome programs, gsettings is required. 

The module specifying services.gnome3.gnome-terminal-server.enable should automatically install the package providing gsettings, if there is one.

### Steps to reproduce

```
command-not-found gsettings 
`gsettings: command not found`
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32892
