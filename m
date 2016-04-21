From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Time-setting problem
Date: Thu, 21 Apr 2016 20:35:47 +0000
Message-ID: <14877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14877
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's impossible to set time and date via timedatectl. @abbradar said that it's a bug.
### Steps to reproduce

$ timedatectl set-time "2016-01-01 00:00:00"
Failed to set time: Changing system settings via systemd is not supported on NixOS.
(It's reproducible for any time and date)
## Technical details
- System: NixOS (with nixpkgs from git)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre78848.9549257

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14877
