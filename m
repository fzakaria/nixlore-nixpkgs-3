From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running 'GNOME on XOrg' doesn't start Gnome
Date: Fri, 15 May 2020 03:04:00 +0000
Message-ID: <87858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87858
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to select 'GNOME on XOrg' session in gdm I get only xterm started. Running gnome-shell directly seems to work.

**To Reproduce**
1. Enable gnome3 (`services.xserver.desktopManager.gnome3.enable = true;`)
2. Enable gdm (`services.xserver.displayManager.gdm.enable = true;`)
3. Log in into 'GNOME on XOrg' session

**Expected behavior**
GNOME Starts

**Additional context**
I could not find any errors in log

**Notify maintainers**
@lethalman @hedning @worldofpeace 

```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87858
