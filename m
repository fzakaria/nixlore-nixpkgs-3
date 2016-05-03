From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installed fonts are not visible to xfontsel
Date: Tue, 03 May 2016 13:09:08 +0000
Message-ID: <15189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15189
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installed fonts like deja-vu mono, fira, etc. are missing from xfontsel and xlsfonts
### Steps to reproduce
- install some fonts (I tried with dejavu_fonts, inconsolata, liberation_ttf, ubuntu_font_family, and some others)
- run xfontsel
- None of the installed fonts are present

I'm not sure if it changes anything, but I enabled `enableFontDir`, rebooted the machine and ran `fc-cache --really-force --verbose`
## Technical details
- System: 16.09.git.fc6eb14 (Flounder)
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15189
