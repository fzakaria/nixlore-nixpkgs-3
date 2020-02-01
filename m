From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXstudio crashes on open file dialog
Date: Sat, 01 Feb 2020 19:18:12 +0000
Message-ID: <79034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79034
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

TeXstudio 2.12.20 crashes whenever I try to access the open file dialog.  The terminal output is:

```
(texstudio:19954): GLib-GIO-ERROR **: 11:08:09.532: Settings schema
'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
Trace/breakpoint trap
```

My desktop manager is MATE 1.22.1.

### Steps to reproduce

Open TeXstudio.  Click File -> Open.  TeXstudio crashes.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.09pre180443.4dd5c93998d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79034
