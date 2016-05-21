From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser does not play videos anymore (without additonal packages)
Date: Sat, 21 May 2016 17:26:48 +0000
Message-ID: <15597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15597
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since issue #15419 is fixed, qutebrowser does not playback videos anymore. Only after qt55.qtmultimedia is installed, it plays videos, but stutters on high quality/in fullscreen. I have not experienced this issue before.
### Steps to reproduce
- install qutebrowser
- try to playback videos in qutebrowser, for example on youtube
- install qt55.qtmultimedia
- restart qutebrowser
- try to playback videos on youtube
- switch to fullscreen
## Technical details
- System: 16.09pre83796.d541e0d
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83796.d541e0d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15597
