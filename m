From: "drvirgilio" <drvirgilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Wayland Support
Date: Fri, 21 Nov 2014 11:22:55 +0000
Message-ID: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to help give NixOS full support for running wayland natively. As you may know wayland is a protocol which aims to replace the antiquated X11 protocol and replace it with something more modern. I'm putting together a list of some tasks . As always, I'm biased and don't know much so any input is greatly appreciated!
- [x] Weston reference implementation
- [x] Xwayland support: Run X11 apps on Wayland (https://github.com/NixOS/nixpkgs/pull/5061)
  - [ ] Test essential applications
- [ ] Support for wayland in NixOS config
  - [ ] Boot into system compositor
  - [ ] Login to session compositor
- [ ] Package applications which support wayland natively
- [ ] Package WMs with wayland and Xwayland support
  - [x] kwin (kde)
  - [x] mutter (gnome)
  - [ ] ~xmonad~ (no wayland support planned upstream)
  - [x] sway (i3)
  - [x] way-cooler

What do you think? How long would it take? Where is the low hanging fruit and which tasks are most difficult? Thanks for everything and happy hacking!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5071
