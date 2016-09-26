From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 15:37:37 +0000
Message-ID: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After my laptop (Lenovo X1 Carbon) has been suspended by closing the lid, opening the lid wakes it up properly but instantly, I get to see the login screen shortly, suspends.

I got this problem after upgrading from 16.03 to 16.09.

If I suspend the laptop with 'systemctl suspend' first and then close the lid, opening the lid will wake up the laptop properly.
### Steps to reproduce

Close lid and let it suspend. Open the lid and then laptop wakes up and after a second it will suspend.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09beta430.c4469ed (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09beta430.c4469ed"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18981
