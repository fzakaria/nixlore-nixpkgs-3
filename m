From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openocd: bump from 0.4.0 to 0.6.1
Date: Sat, 09 Feb 2013 14:21:23 +0000
Message-ID: <308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
- Remove commented out "GuruPlug installer" stuff that hasn't worked
  since openocd 0.2.0 (according to the comments).
- Build with support for the following JTAG hardware:
  - Segger J-Link
  - Raisonance RLink
  - Keil ULINK
  - STMicroelectronics ST-Link

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308
base-commit: ad057db2d61aa1013a7b06a26d7e2167d8224be8
