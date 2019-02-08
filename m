From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabled Virtual Keyboard at login is stuck afterward
Date: Fri, 08 Feb 2019 00:47:29 +0000
Message-ID: <55423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55423
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clicked on the Virtual Keyboard once, and it is now called every time I click on password input box.
Click Virtual Keyboard button.
Toggle button off.
Click on password field to type. Virtual Keyboard comes back. Try to dismiss by clicking the "hide" button. It hides, but after clicking on the password field again, it shows up again.

### Steps to reproduce

Click Virtual Keyboard button.
Toggle button off.
Click on password field to type. Virtual Keyboard comes back. Try to dismiss by clicking the "hide" button. It hides, but after clicking on the password field again, it shows up.

## Technical details

(Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55423
