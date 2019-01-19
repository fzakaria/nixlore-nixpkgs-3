From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseeffects requires gnome3-dconf
Date: Sat, 19 Jan 2019 21:27:22 +0000
Message-ID: <54341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54341
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
'''
dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
'''

I know about #41886, but this is not a service and it would be awesome if installing pulseaudio bring automaticaly that programs.dconf.enable = true.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54341
