From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timedated not working because /etc/localtime does not point to /usr/share/zoneinfo
Date: Fri, 27 May 2016 10:07:30 +0000
Message-ID: <15746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15746
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

systemd-timedated does not start up because it expects the /etc/localtime symlink to point to /usr/share/zoneinfo/*
### Steps to reproduce

try to start systemd-timedated
## Technical details
- System: NixOS unstable
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre84171.6d16979

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15746
