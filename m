From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Container interface is not removed when declarative container is removed.
Date: Sun, 19 Jun 2016 06:40:32 +0000
Message-ID: <16330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16330
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Container interface is not removed when declarative container is removed. They are removed only after reboot
### Steps to reproduce

Add a declarative container `test-1`, rebuild systemd, remove container, rebuild system, observe `ve-test-1` in `ifconfig`.
## Technical details
- System: 16.03.946.256ebc4 (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16330
