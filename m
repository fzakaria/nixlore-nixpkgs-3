From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hibernate not resume
Date: Sat, 15 Apr 2017 16:29:16 +0000
Message-ID: <24933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24933
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
after resume from hibernate the system doesn't load 
(just a blinking underscore on the upper left corner)
i have to use the reset button to use my laptop again

### Steps to reproduce
execute: systemctl hibernate


## Technical details

* System: 16.09.1932.f2bde3c7df (Flounder)
* Nix version: nix-env (Nix) 1.11.8
* [configuration.nix](https://github.com/StillerHarpo/nixosconfiguration/blob/master/configuration.nix) (i was trying it without the sleep and boot.resumeDevice option before)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24933
