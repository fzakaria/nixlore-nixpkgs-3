From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pavucontrol: no controls (no desktop-xmonad)
Date: Thu, 01 Dec 2016 02:46:49 +0000
Message-ID: <20829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20829
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I discovered today that when i open pavucontrol I am unable to raise or lower the volume, as the sliders are no longer present. I think it started to behave like that after I updated the system to 17.03, but I'm not 100% sure on that, as I noticed this problem today, because I don't open pavucontol that often.
It's not much of a problem for the master volume, as I have keyboard shortcuts for that, but for individual apps, such as chromium or firefox (if I accidentaly lower the volume I am not able to raise it again).
I use xmonad with no desktop environment.

Here is a screenshot, hope it clarifies what I described above.
![pavucontrol-with-no-controls](http://i.imgur.com/WLT8vjp.png)

### Steps to reproduce
I dunno, I think it was because of the update, so:
`sudo nixos-rebuild switch`


## Technical details

* System: 17.03pre96298.b09435e (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03pre96298.b09435e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20829
