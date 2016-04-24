From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meld(gui diff tool) requires installed dconf
Date: Sun, 24 Apr 2016 14:21:10 +0000
Message-ID: <14947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14947
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have use the i3wm and dconf was not installed by default.
The meld configuration can't change.
(.meld-wrapped:6905): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

After installing dconf the meld working fine.
### Steps to reproduce

Run meld without dconf installed;
- System: 16.03.526.567b65d (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.526.567b65d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14947
