From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notify-osd cannot send message
Date: Fri, 15 Feb 2019 10:29:25 +0000
Message-ID: <55817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55817
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

> GLib-GIO-Message: 11:25:13.647: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
> 
> ** (notify-osd:16786): WARNING **: 11:25:13.648: Another instance has already registered org.freedesktop.Notifications
> 
> ** (notify-osd:16786): WARNING **: 11:25:13.648: Could not register instance
> 

### Steps to reproduce
Desktop environment plasma5.

```
notify-osd a # not a typo
```

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.git.168cbb3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1571.7795a7ad5f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55817
