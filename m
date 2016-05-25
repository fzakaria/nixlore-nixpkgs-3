From: "stebulus" <stebulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptic error message from freebsd trivial-bootstrap.sh
Date: Wed, 25 May 2016 01:45:25 +0000
Message-ID: <15683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15683
X-GitHub-Login: stebulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When prerequisite packages are missing, trivial-bootstrap.sh fails when the cryptic message "$2: unbound variable".
### Steps to reproduce

Do not install gnugrep.
Install the nix package manager.
Run `nix-env -i hello`
Read the error message.
## Technical details
- System: FreeBSD 10.3
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15683
