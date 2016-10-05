From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading to 16.09, cannot log in with GNOME 3.
Date: Wed, 05 Oct 2016 18:11:37 +0000
Message-ID: <19269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19269
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading NixOS to 16.09, trying to log in with GNOME 3 does not work: the screen is changing a few times and i am put back to the login prompt (`lightdm`).

I can still log in from console or with Xmonad.
### Steps to reproduce

Try to log in with GNOME 3 desktop.
## Technical details
- NixOS: `16.09.680.4e14fd5 (Flounder)`.
- Nix version: `1.11.4`.
- Nixpkgs version: `16.09.680.4e14fd5`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19269
