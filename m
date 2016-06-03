From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer. icons are absent [Failed reading PNG because unable to find libpng12.so.0]
Date: Fri, 03 Jun 2016 20:14:27 +0000
Message-ID: <15965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15965
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the teamviewer GUI the images are absent. Does't show a big blue connect button and other icons. So, I can't click to connect to the shared session.
Log show a several messages like below. I guess one message per one png icon on the UI.
err:wincodecs:PngDecoder_CreateInstance Failed reading PNG because unable to find libpng12.so.0

The libpng is installed. By `find` I found many installations in the /nix/store. In all places symlink libpng.so.0 is exists.
### Steps to reproduce

Install and run teamviewer.
## Technical details
- System: 16.03.802.01f5711 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.802.01f5711"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15965
