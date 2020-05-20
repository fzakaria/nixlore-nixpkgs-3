From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package displaycal broken in 20.03
Date: Wed, 20 May 2020 01:13:07 +0000
Message-ID: <88226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88226
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
DisplayCal, an application for calibrating one's monitor, is not functional in 20.03, though it builds.

**To Reproduce**
Steps to reproduce the behavior:
1. Install displaycal
2. Plug in a calibration device
3. Click the "Profile and Calibrate" button near the bottom of the GUI
4. DisplayCal can not find the package `wx` and refuses to continue. 

**Expected behavior**
DisplayCal should move to the next screen and start the calibration process.

**Additional context**
The package builds, but does not function. The 3.5 version that is packaged is pretty far out of date, so I've started to try and update the package [here](https://github.com/paperdigits/nixpkgs/blob/displaycal/pkgs/applications/graphics/displaycal/default.nix), but the compilation fails.

I have a calibration device and am looking for help to get this working.

**Notify maintainers**
@MarcWeber

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88226
