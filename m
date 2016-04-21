From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cache.nixos.org sometimes unreachable
Date: Thu, 21 Apr 2016 15:34:59 +0000
Message-ID: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to install or build anything, it usually downloads a lot of packages, but some others time out on cache.nixos.org (only some of the mirrors seem to be down, so it's always different packages), and I have to retry the build a few times before it succeeds.
### Steps to reproduce

Do anything that requires package downloads.
## Technical details
- System: NixOS 16.09pre79453.32b7b00
- Nix version: 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14874
