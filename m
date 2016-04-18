From: "Semptic" <Semptic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating nix-channel with sudo fails
Date: Mon, 18 Apr 2016 08:15:14 +0000
Message-ID: <14796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14796
X-GitHub-Login: Semptic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `sudo nix-channel --update` fails on osx 10.11.3 with `unable to check ‘https://nixos.org/channels/nixpkgs-unstable’`. Running without `sudo` doesn't have this issue and updates properly.
Maybe this is expected behaviour, but then the message is totally misleading for an nix beginner.
### Steps to reproduce

Install nix with `curl https://nixos.org/nix/install | sh` and run `sudo nix-channel --update`
## Technical details
- System: osx 10.11.3  
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre80183.551296a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14796
